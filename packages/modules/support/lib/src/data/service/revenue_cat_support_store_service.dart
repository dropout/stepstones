import 'dart:async';

import 'package:core/core.dart';
import 'package:support/src/data/mapper/support_failure_mapper.dart';
import 'package:support/src/data/mapper/support_product_mapper.dart';
import 'package:support/src/data/mapper/supporter_status_mapper.dart';
import 'package:support/src/data/service/revenue_cat_client.dart';
import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:support/src/domain/enum/support_product_kind.dart';
import 'package:support/src/domain/failure/support_failure.dart';
import 'package:support/src/domain/service/support_store_service.dart';
import 'package:support/src/public/support_config.dart';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class RevenueCatSupportStoreService with LoggerMixin implements SupportStoreService {
  final RevenueCatClient client;
  final SupportConfig config;
  final TargetPlatform platform;
  final CrashlyticsService crashlyticsService;

  final _statusController = StreamController<SupporterStatusEntity>.broadcast();

  /// Packages of the last [getProducts] call by product id, needed to start a purchase.
  final _packages = <String, Package>{};

  bool _isConfigured = false;

  Future<void> _pendingAccountChange = Future.value();

  RevenueCatSupportStoreService({
    required this.client,
    required this.config,
    required this.platform,
    required this.crashlyticsService,
  });

  String get _apiKey => switch (platform) {
    TargetPlatform.iOS || TargetPlatform.macOS => config.appleApiKey,
    TargetPlatform.android => config.googleApiKey,
    _ => '',
  };

  /// Configures the SDK once; without a key, or when it fails, purchases stay unavailable.
  Future<void> initialize() async {
    if (_isConfigured) return;
    if (_apiKey.isEmpty) {
      logger.w('No RevenueCat API key for $platform; support purchases are off.');
      return;
    }
    try {
      await client.configure(_apiKey);
      client.addCustomerInfoUpdateListener(_onCustomerInfo);
      _isConfigured = true;
    } catch (e, stack) {
      // Startup must go on without purchases.
      crashlyticsService.recordError(exception: e, stackTrace: stack, reason: 'Unable to configure RevenueCat.');
    }
  }

  Future<void> dispose() async {
    if (_isConfigured) client.removeCustomerInfoUpdateListener(_onCustomerInfo);
    await _statusController.close();
  }

  @override
  Future<Result<List<SupportProductEntity>, LoadProductsFailure>> getProducts() async {
    if (!_isConfigured) return const Err(StoreUnavailable());
    await _awaitAccountChanges();
    return Result.guard(() async {
      final offerings = await client.getOfferings();
      final tips = offerings.all[config.tipsOfferingId]?.availablePackages ?? const <Package>[];
      final monthly = offerings.all[config.supporterOfferingId]?.monthly;
      _packages
        ..clear()
        ..addEntries([...tips, ?monthly].map((p) => MapEntry(p.storeProduct.identifier, p)));
      return [
        ...tips.map((p) => p.toSupportProduct(SupportProductKind.tip)),
        if (monthly != null) monthly.toSupportProduct(SupportProductKind.monthlySubscription),
      ];
    }, mapError: (e) => e.toLoadProductsFailure());
  }

  @override
  Future<Result<SupporterStatusEntity, PurchaseFailure>> purchase(String productId) async {
    if (!_isConfigured) return const Err(StoreUnavailable());
    final package = _packages[productId];
    if (package == null) throw StateError('Unknown product $productId; load the products first.');
    await _awaitAccountChanges();
    return Result.guard(() async {
      final result = await client.purchasePackage(package);
      return _toStatus(result.customerInfo);
    }, mapError: (e) => e.toPurchaseFailure());
  }

  @override
  Future<Result<SupporterStatusEntity, RestoreFailure>> restorePurchases() async {
    if (!_isConfigured) return const Err(StoreUnavailable());
    await _awaitAccountChanges();
    return Result.guard(
      () async => _toStatus(await client.restorePurchases()),
      mapError: (e) => e.toRestoreFailure(),
    );
  }

  @override
  Stream<SupporterStatusEntity> get supporterStatusStream {
    if (!_isConfigured) return Stream.value(const SupporterStatusEntity());

    final output = StreamController<SupporterStatusEntity>();
    var hasUpdate = false;
    // Listen before fetching, so an account change during the fetch is not lost.
    final updates = _statusController.stream.listen((status) {
      hasUpdate = true;
      output.add(status);
    });
    output.onCancel = updates.cancel;
    _awaitAccountChanges()
        .then((_) => client.getCustomerInfo())
        .then(
          (info) {
            // A newer update already arrived; the fetched snapshot would be stale.
            if (!hasUpdate && !output.isClosed) output.add(_toStatus(info));
          },
          onError: (Object e, StackTrace stack) {
            // Offline: live updates still arrive once the store is reachable.
            crashlyticsService.recordError(
              exception: e,
              stackTrace: stack,
              reason: 'Unable to fetch the supporter status.',
            );
          },
        );
    return output.stream;
  }

  @override
  Future<void> identify(String userId) => _runAccountChange(() async {
    if (!_isConfigured) return;
    final result = await client.logIn(userId);
    _onCustomerInfo(result.customerInfo);
  });

  @override
  Future<void> forget() => _runAccountChange(() async {
    // Logging out an anonymous customer is an SDK error.
    if (!_isConfigured || await client.isAnonymous) return;
    _onCustomerInfo(await client.logOut());
  });

  /// Runs account changes one at a time; store calls wait for them so purchases land on the right customer.
  Future<void> _runAccountChange(Future<void> Function() change) {
    final run = _pendingAccountChange.then((_) => change());
    // A failed change is reported by the caller and must not block later store calls.
    _pendingAccountChange = run.then((_) {}, onError: (_) {});
    return run;
  }

  Future<void> _awaitAccountChanges() => _pendingAccountChange;

  void _onCustomerInfo(CustomerInfo info) {
    if (!_statusController.isClosed) _statusController.add(_toStatus(info));
  }

  SupporterStatusEntity _toStatus(CustomerInfo info) =>
      info.toSupporterStatus(entitlementId: config.supporterEntitlementId);
}
