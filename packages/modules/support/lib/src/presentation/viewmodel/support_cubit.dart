import 'dart:async';

import 'package:core/core.dart';
import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:support/src/domain/enum/support_product_kind.dart';
import 'package:support/src/domain/enum/supporter_level.dart';
import 'package:support/src/domain/failure/support_failure.dart';
import 'package:support/src/domain/service/support_store_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_cubit.freezed.dart';

/// Results the screen confirms to the user once, then clears with [SupportCubit.outcomeShown].
enum SupportOutcome { tipThanks, subscribed, pending, notAllowed, failed, restored, nothingToRestore }

@freezed
sealed class SupportState with _$SupportState {
  const SupportState._();

  const factory SupportState.loading() = SupportLoadingState;

  /// No products could be loaded, or none are on sale.
  const factory SupportState.unavailable() = SupportUnavailableState;

  const factory SupportState.loaded({
    /// Ordered by price, lowest first.
    required List<SupportProductEntity> tips,
    SupportProductEntity? subscription,
    @Default(SupporterStatusEntity()) SupporterStatusEntity status,
    String? selectedTipId,

    /// A purchase or restore is in progress.
    @Default(false) bool isBusy,
    SupportOutcome? outcome,
  }) = SupportLoadedState;
}

class SupportCubit extends Cubit<SupportState> with LoggerMixin {
  final SupportStoreService storeService;
  final CrashlyticsService crashlyticsService;

  StreamSubscription<SupporterStatusEntity>? _statusSubscription;
  SupporterStatusEntity _status = const SupporterStatusEntity();

  SupportCubit({
    required this.storeService,
    required this.crashlyticsService,
  }) : super(const SupportState.loading());

  Future<void> load() async {
    emit(const SupportState.loading());
    _statusSubscription ??= storeService.supporterStatusStream.listen(
      _onStatus,
      onError: (Object e, StackTrace stack) => crashlyticsService.recordError(
        exception: e,
        stackTrace: stack,
        reason: 'Unable to read the supporter status.',
      ),
    );
    try {
      final result = await storeService.getProducts();
      if (result case Err(error: UnknownSupportFailure(:final cause), :final stackTrace)) {
        crashlyticsService.recordError(
          exception: cause,
          stackTrace: stackTrace,
          reason: 'Unable to load support products.',
        );
      }
      if (isClosed) return;
      emit(switch (result) {
        Ok(:final value) => _loadedOrUnavailable(value),
        Err() => const SupportState.unavailable(),
      });
    } catch (e, stack) {
      crashlyticsService.recordError(exception: e, stackTrace: stack, reason: 'Unable to load support products.');
      if (!isClosed) emit(const SupportState.unavailable());
    }
  }

  /// Selects the tip with [productId], or clears the selection when it is already selected.
  void selectTip(String productId) {
    final current = state;
    if (current is! SupportLoadedState || current.isBusy) return;
    emit(
      current.copyWith(
        selectedTipId: current.selectedTipId == productId ? null : productId,
        outcome: null,
      ),
    );
  }

  Future<void> purchaseSelectedTip() async {
    final current = state;
    if (current is! SupportLoadedState) return;
    final tipId = current.selectedTipId;
    if (tipId == null) return;
    await _purchase(tipId, successOutcome: SupportOutcome.tipThanks);
  }

  Future<void> subscribe() async {
    final current = state;
    if (current is! SupportLoadedState) return;
    final subscription = current.subscription;
    if (subscription == null) return;
    await _purchase(subscription.id, successOutcome: SupportOutcome.subscribed);
  }

  Future<void> restorePurchases() async {
    final current = state;
    if (current is! SupportLoadedState || current.isBusy) return;
    emit(current.copyWith(isBusy: true, outcome: null));
    try {
      final result = await storeService.restorePurchases();
      if (result case Err(error: UnknownSupportFailure(:final cause), :final stackTrace)) {
        crashlyticsService.recordError(
          exception: cause,
          stackTrace: stackTrace,
          reason: 'Unable to restore purchases.',
        );
      }
      if (result case Ok(:final value)) _status = value;
      _emitLoaded(
        (s) => s.copyWith(
          isBusy: false,
          status: _status,
          outcome: switch (result) {
            Ok(:final value) when value.level == SupporterLevel.none => SupportOutcome.nothingToRestore,
            Ok() => SupportOutcome.restored,
            Err() => SupportOutcome.failed,
          },
        ),
      );
    } catch (e, stack) {
      crashlyticsService.recordError(exception: e, stackTrace: stack, reason: 'Unable to restore purchases.');
      _emitLoaded((s) => s.copyWith(isBusy: false, outcome: SupportOutcome.failed));
    }
  }

  void outcomeShown() => _emitLoaded((s) => s.copyWith(outcome: null));

  Future<void> _purchase(String productId, {required SupportOutcome successOutcome}) async {
    final current = state;
    if (current is! SupportLoadedState || current.isBusy) return;
    emit(current.copyWith(isBusy: true, outcome: null));
    try {
      final result = await storeService.purchase(productId);
      if (result case Err(error: UnknownSupportFailure(:final cause), :final stackTrace)) {
        crashlyticsService.recordError(
          exception: cause,
          stackTrace: stackTrace,
          reason: 'Unable to complete a support purchase.',
        );
      }
      if (result case Ok(:final value)) _status = value;
      _emitLoaded(
        (s) => s.copyWith(
          isBusy: false,
          status: _status,
          selectedTipId: result is Ok ? null : s.selectedTipId,
          outcome: switch (result) {
            Ok() => successOutcome,
            Err(error: PurchaseCancelled()) => null,
            Err(error: PurchasePending()) => SupportOutcome.pending,
            Err(error: PurchaseNotAllowed()) => SupportOutcome.notAllowed,
            Err(error: StoreUnavailable() || UnknownSupportFailure()) => SupportOutcome.failed,
          },
        ),
      );
    } catch (e, stack) {
      crashlyticsService.recordError(exception: e, stackTrace: stack, reason: 'Unable to complete a support purchase.');
      _emitLoaded((s) => s.copyWith(isBusy: false, outcome: SupportOutcome.failed));
    }
  }

  SupportState _loadedOrUnavailable(List<SupportProductEntity> products) {
    final tips = products.where((p) => p.kind == SupportProductKind.tip).toList()
      ..sort((a, b) => a.price.compareTo(b.price));
    final subscription = products.where((p) => p.kind == SupportProductKind.monthlySubscription).firstOrNull;
    if (tips.isEmpty && subscription == null) return const SupportState.unavailable();
    return SupportState.loaded(tips: tips, subscription: subscription, status: _status);
  }

  void _onStatus(SupporterStatusEntity status) {
    _status = status;
    _emitLoaded((s) => s.copyWith(status: status));
  }

  /// The screen can be popped while the store sheet is open.
  void _emitLoaded(SupportLoadedState Function(SupportLoadedState) update) {
    final current = state;
    if (isClosed || current is! SupportLoadedState) return;
    emit(update(current));
  }

  @override
  Future<void> close() async {
    await _statusSubscription?.cancel();
    return super.close();
  }
}
