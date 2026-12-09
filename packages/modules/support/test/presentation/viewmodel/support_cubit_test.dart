import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:support/src/domain/enum/support_product_kind.dart';
import 'package:support/src/domain/failure/support_failure.dart';
import 'package:support/src/presentation/viewmodel/support_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support_mock_definitions.dart';

const _tipLarge = SupportProductEntity(id: 'tip_large', kind: SupportProductKind.tip, priceLabel: '€9.99', price: 9.99);
const _tipSmall = SupportProductEntity(id: 'tip_small', kind: SupportProductKind.tip, priceLabel: '€1.99', price: 1.99);
const _monthly = SupportProductEntity(
  id: 'supporter_monthly',
  kind: SupportProductKind.monthlySubscription,
  priceLabel: '€2.99',
  price: 2.99,
);
const _tipper = SupporterStatusEntity(tipCount: 1);
const _subscriber = SupporterStatusEntity(hasActiveSubscription: true, managementUrl: 'https://example.test/manage');

const _loaded = SupportState.loaded(tips: [_tipSmall, _tipLarge], subscription: _monthly);

void main() {
  late MockSupportStoreService storeService;
  late MockCrashlyticsService crashlyticsService;
  late StreamController<SupporterStatusEntity> statuses;

  setUp(() {
    storeService = MockSupportStoreService();
    crashlyticsService = MockCrashlyticsService();
    statuses = StreamController<SupporterStatusEntity>.broadcast();
    when(() => storeService.supporterStatusStream).thenAnswer((_) => statuses.stream);
    when(() => storeService.getProducts()).thenAnswer((_) async => const Ok([_tipLarge, _tipSmall, _monthly]));
  });

  tearDown(() => statuses.close());

  SupportCubit buildCubit() => SupportCubit(storeService: storeService, crashlyticsService: crashlyticsService);

  void verifyRecorded(Object error) => verify(
    () => crashlyticsService.recordError(
      exception: error,
      stackTrace: any(named: 'stackTrace'),
      reason: any(named: 'reason'),
    ),
  ).called(1);

  group('load', () {
    blocTest<SupportCubit, SupportState>(
      'emits tips ordered by price and the subscription',
      build: buildCubit,
      act: (cubit) => cubit.load(),
      expect: () => [const SupportState.loading(), _loaded],
    );

    blocTest<SupportCubit, SupportState>(
      'emits unavailable when no products are on sale',
      setUp: () => when(() => storeService.getProducts()).thenAnswer((_) async => const Ok([])),
      build: buildCubit,
      act: (cubit) => cubit.load(),
      expect: () => [const SupportState.loading(), const SupportState.unavailable()],
    );

    blocTest<SupportCubit, SupportState>(
      'emits unavailable without reporting an unreachable store',
      setUp: () => when(() => storeService.getProducts()).thenAnswer((_) async => const Err(StoreUnavailable())),
      build: buildCubit,
      act: (cubit) => cubit.load(),
      expect: () => [const SupportState.loading(), const SupportState.unavailable()],
      verify: (_) => verifyNever(
        () => crashlyticsService.recordError(
          exception: any(named: 'exception'),
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ),
    );

    final cause = Exception('backend');
    blocTest<SupportCubit, SupportState>(
      'reports an unknown failure',
      setUp: () => when(() => storeService.getProducts()).thenAnswer((_) async => Err(UnknownSupportFailure(cause))),
      build: buildCubit,
      act: (cubit) => cubit.load(),
      expect: () => [const SupportState.loading(), const SupportState.unavailable()],
      verify: (_) => verifyRecorded(cause),
    );

    blocTest<SupportCubit, SupportState>(
      'follows status changes',
      build: buildCubit,
      act: (cubit) async {
        await cubit.load();
        statuses.add(_tipper);
      },
      expect: () => [const SupportState.loading(), _loaded, _loaded.copyWithStatus(_tipper)],
    );
  });

  group('selectTip', () {
    blocTest<SupportCubit, SupportState>(
      'selects a tip and clears it on a second tap',
      build: buildCubit,
      seed: () => _loaded,
      act: (cubit) => cubit
        ..selectTip('tip_small')
        ..selectTip('tip_small'),
      expect: () => [_loaded.withSelection('tip_small'), _loaded],
    );
  });

  group('purchaseSelectedTip', () {
    final selected = (_loaded as SupportLoadedState).copyWith(selectedTipId: 'tip_small');

    blocTest<SupportCubit, SupportState>(
      'thanks the user and clears the selection',
      setUp: () => when(() => storeService.purchase('tip_small')).thenAnswer((_) async => const Ok(_tipper)),
      build: buildCubit,
      seed: () => selected,
      act: (cubit) => cubit.purchaseSelectedTip(),
      expect: () => [
        selected.copyWith(isBusy: true),
        (_loaded as SupportLoadedState).copyWith(status: _tipper, outcome: SupportOutcome.tipThanks),
      ],
    );

    blocTest<SupportCubit, SupportState>(
      'returns quietly when the user cancels',
      setUp: () =>
          when(() => storeService.purchase('tip_small')).thenAnswer((_) async => const Err(PurchaseCancelled())),
      build: buildCubit,
      seed: () => selected,
      act: (cubit) => cubit.purchaseSelectedTip(),
      expect: () => [selected.copyWith(isBusy: true), selected],
    );

    for (final (failure, outcome) in [
      (const PurchasePending(), SupportOutcome.pending),
      (const PurchaseNotAllowed(), SupportOutcome.notAllowed),
      (const StoreUnavailable(), SupportOutcome.failed),
    ]) {
      blocTest<SupportCubit, SupportState>(
        'shows $outcome for ${failure.runtimeType}',
        setUp: () => when(() => storeService.purchase('tip_small')).thenAnswer((_) async => Err(failure)),
        build: buildCubit,
        seed: () => selected,
        act: (cubit) => cubit.purchaseSelectedTip(),
        expect: () => [
          selected.copyWith(isBusy: true),
          selected.copyWith(outcome: outcome),
        ],
      );
    }

    final error = StateError('bug');
    blocTest<SupportCubit, SupportState>(
      'reports a thrown error and shows the failure',
      setUp: () => when(() => storeService.purchase('tip_small')).thenThrow(error),
      build: buildCubit,
      seed: () => selected,
      act: (cubit) => cubit.purchaseSelectedTip(),
      expect: () => [
        selected.copyWith(isBusy: true),
        selected.copyWith(outcome: SupportOutcome.failed),
      ],
      verify: (_) => verifyRecorded(error),
    );

    blocTest<SupportCubit, SupportState>(
      'does nothing without a selection',
      build: buildCubit,
      seed: () => _loaded,
      act: (cubit) => cubit.purchaseSelectedTip(),
      expect: () => <SupportState>[],
    );
  });

  group('subscribe', () {
    blocTest<SupportCubit, SupportState>(
      'confirms the subscription',
      setUp: () =>
          when(() => storeService.purchase('supporter_monthly')).thenAnswer((_) async => const Ok(_subscriber)),
      build: buildCubit,
      seed: () => _loaded,
      act: (cubit) => cubit.subscribe(),
      expect: () => [
        (_loaded as SupportLoadedState).copyWith(isBusy: true),
        (_loaded as SupportLoadedState).copyWith(status: _subscriber, outcome: SupportOutcome.subscribed),
      ],
    );
  });

  group('restorePurchases', () {
    blocTest<SupportCubit, SupportState>(
      'confirms restored support',
      setUp: () => when(() => storeService.restorePurchases()).thenAnswer((_) async => const Ok(_tipper)),
      build: buildCubit,
      seed: () => _loaded,
      act: (cubit) => cubit.restorePurchases(),
      expect: () => [
        (_loaded as SupportLoadedState).copyWith(isBusy: true),
        (_loaded as SupportLoadedState).copyWith(status: _tipper, outcome: SupportOutcome.restored),
      ],
    );

    blocTest<SupportCubit, SupportState>(
      'says when there is nothing to restore',
      setUp: () =>
          when(() => storeService.restorePurchases()).thenAnswer((_) async => const Ok(SupporterStatusEntity())),
      build: buildCubit,
      seed: () => _loaded,
      act: (cubit) => cubit.restorePurchases(),
      expect: () => [
        (_loaded as SupportLoadedState).copyWith(isBusy: true),
        (_loaded as SupportLoadedState).copyWith(outcome: SupportOutcome.nothingToRestore),
      ],
    );
  });

  blocTest<SupportCubit, SupportState>(
    'outcomeShown clears the outcome',
    build: buildCubit,
    seed: () => (_loaded as SupportLoadedState).copyWith(outcome: SupportOutcome.tipThanks),
    act: (cubit) => cubit.outcomeShown(),
    expect: () => [_loaded],
  );

  test('close cancels the status subscription', () async {
    final cubit = buildCubit();
    await cubit.load();
    expect(statuses.hasListener, isTrue);

    await cubit.close();

    expect(statuses.hasListener, isFalse);
  });
}

extension on SupportState {
  SupportState withSelection(String tipId) => (this as SupportLoadedState).copyWith(selectedTipId: tipId);

  SupportState copyWithStatus(SupporterStatusEntity status) => (this as SupportLoadedState).copyWith(status: status);
}
