import 'dart:async';

import 'package:core/core.dart';
import 'package:support/support.dart';
import 'package:support/src/data/service/revenue_cat_support_store_service.dart';
import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:support/src/domain/failure/support_failure.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../support_mock_definitions.dart';

final _storeUnavailable = isA<Err<dynamic, dynamic>>().having((e) => e.error, 'error', const StoreUnavailable());

CustomerInfo _customerInfo({int tips = 0}) => CustomerInfo(
  const EntitlementInfos({}, {}),
  const {},
  const [],
  const [],
  [for (var i = 0; i < tips; i++) StoreTransaction('t$i', 'tip_small', '2026-01-01')],
  '2026-01-01',
  'user',
  const {},
  '2026-01-01',
);

void main() {
  late MockRevenueCatClient client;
  late MockCrashlyticsService crashlyticsService;

  setUpAll(() => registerFallbackValue((CustomerInfo _) {}));

  setUp(() {
    client = MockRevenueCatClient();
    crashlyticsService = MockCrashlyticsService();
  });

  RevenueCatSupportStoreService buildService({
    String appleApiKey = '',
    String googleApiKey = '',
    TargetPlatform platform = TargetPlatform.iOS,
  }) => RevenueCatSupportStoreService(
    client: client,
    config: SupportConfig(appleApiKey: appleApiKey, googleApiKey: googleApiKey),
    platform: platform,
    crashlyticsService: crashlyticsService,
  );

  group('without an API key', () {
    test('never configures the SDK', () async {
      await buildService(googleApiKey: 'goog_key').initialize();
      verifyNever(() => client.configure(any()));
    });

    test('reports the store as unavailable', () async {
      final service = buildService();
      await service.initialize();

      expect(await service.getProducts(), _storeUnavailable);
      expect(await service.purchase('tip_small'), _storeUnavailable);
      expect(await service.restorePurchases(), _storeUnavailable);
    });

    test('emits an empty status', () async {
      final service = buildService();
      await service.initialize();

      expect(await service.supporterStatusStream.toList(), [const SupporterStatusEntity()]);
    });

    test('ignores account changes', () async {
      final service = buildService();
      await service.initialize();
      await service.identify('user-1');
      await service.forget();

      verifyNever(() => client.logIn(any()));
      verifyNever(() => client.logOut());
    });
  });

  group('initialize', () {
    test('configures the SDK with the key of the current platform', () async {
      when(() => client.configure(any())).thenAnswer((_) async {});
      when(() => client.addCustomerInfoUpdateListener(any())).thenReturn(null);

      await buildService(
        appleApiKey: 'appl_key',
        googleApiKey: 'goog_key',
        platform: TargetPlatform.android,
      ).initialize();

      verify(() => client.configure('goog_key')).called(1);
    });

    test('records a failed configuration and leaves the store unavailable', () async {
      final error = Exception('bad key');
      when(() => client.configure(any())).thenThrow(error);
      final service = buildService(appleApiKey: 'appl_key');

      await service.initialize();

      verify(
        () => crashlyticsService.recordError(
          exception: error,
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ).called(1);
      expect(await service.getProducts(), _storeUnavailable);
    });
  });

  test('forget skips anonymous customers', () async {
    when(() => client.configure(any())).thenAnswer((_) async {});
    when(() => client.addCustomerInfoUpdateListener(any())).thenReturn(null);
    when(() => client.isAnonymous).thenAnswer((_) async => true);
    final service = buildService(appleApiKey: 'appl_key');
    await service.initialize();

    await service.forget();

    verifyNever(() => client.logOut());
  });

  group('supporterStatusStream', () {
    late RevenueCatSupportStoreService service;

    setUp(() async {
      when(() => client.configure(any())).thenAnswer((_) async {});
      when(() => client.addCustomerInfoUpdateListener(any())).thenReturn(null);
      service = buildService(appleApiKey: 'appl_key');
      await service.initialize();
    });

    test('emits the fetched status', () async {
      when(() => client.getCustomerInfo()).thenAnswer((_) async => _customerInfo(tips: 1));

      expect(await service.supporterStatusStream.first, const SupporterStatusEntity(tipCount: 1));
    });

    test('keeps the newer account status over a slower fetch', () async {
      final fetch = Completer<CustomerInfo>();
      when(() => client.getCustomerInfo()).thenAnswer((_) => fetch.future);
      when(() => client.logIn('user-1'))
          .thenAnswer((_) async => LogInResult(created: false, customerInfo: _customerInfo(tips: 2)));
      final emitted = <SupporterStatusEntity>[];
      final subscription = service.supporterStatusStream.listen(emitted.add);
      await pumpEventQueue();

      await service.identify('user-1');
      fetch.complete(_customerInfo());
      await pumpEventQueue();

      expect(emitted, [const SupporterStatusEntity(tipCount: 2)]);
      await subscription.cancel();
    });

    test('records a failed fetch and still delivers later updates', () async {
      final error = Exception('offline');
      when(() => client.getCustomerInfo()).thenThrow(error);
      when(() => client.logIn('user-1'))
          .thenAnswer((_) async => LogInResult(created: false, customerInfo: _customerInfo(tips: 1)));
      final emitted = <SupporterStatusEntity>[];
      final subscription = service.supporterStatusStream.listen(emitted.add, onError: (_) => fail('stream errored'));
      await pumpEventQueue();

      await service.identify('user-1');
      await pumpEventQueue();

      verify(
        () => crashlyticsService.recordError(
          exception: error,
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ).called(1);
      expect(emitted, [const SupporterStatusEntity(tipCount: 1)]);
      await subscription.cancel();
    });

    test('store calls wait for an account change in progress', () async {
      final logIn = Completer<LogInResult>();
      when(() => client.logIn('user-1')).thenAnswer((_) => logIn.future);
      when(() => client.restorePurchases()).thenAnswer((_) async => _customerInfo());

      final identify = service.identify('user-1');
      final restore = service.restorePurchases();
      await pumpEventQueue();
      verifyNever(() => client.restorePurchases());

      logIn.complete(LogInResult(created: false, customerInfo: _customerInfo()));
      await identify;
      await restore;
      verify(() => client.restorePurchases()).called(1);
    });
  });
}
