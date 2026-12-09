import 'dart:async';

import 'package:core/core.dart';
import 'package:support/src/domain/service/support_account_sync_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../support_mock_definitions.dart';

void main() {
  late MockSupportAuthPort authPort;
  late MockSupportStoreService storeService;
  late MockCrashlyticsService crashlyticsService;
  late StreamController<String?> userIds;
  late SupportAccountSyncManager manager;

  setUp(() {
    authPort = MockSupportAuthPort();
    storeService = MockSupportStoreService();
    crashlyticsService = MockCrashlyticsService();
    userIds = StreamController<String?>();
    when(() => authPort.signedInUserIdStream).thenAnswer((_) => userIds.stream);
    when(() => storeService.identify(any())).thenAnswer((_) async {});
    when(() => storeService.forget()).thenAnswer((_) async {});
    manager = SupportAccountSyncManager(
      authPort: authPort,
      storeService: storeService,
      crashlyticsService: crashlyticsService,
    );
  });

  tearDown(() async {
    await manager.stop();
    await userIds.close();
  });

  test('identifies a signed-in user and forgets on sign-out', () async {
    manager.start();
    userIds
      ..add('user-1')
      ..add(null);
    await pumpEventQueue();

    verifyInOrder([
      () => storeService.identify('user-1'),
      () => storeService.forget(),
    ]);
  });

  test('ignores repeated sessions of the same user', () async {
    manager.start();
    userIds
      ..add('user-1')
      ..add('user-1');
    await pumpEventQueue();

    verify(() => storeService.identify('user-1')).called(1);
  });

  test('start is idempotent', () async {
    manager.start();
    manager.start();
    await pumpEventQueue();

    verify(() => authPort.signedInUserIdStream).called(1);
  });

  test('records a failed link and keeps syncing', () async {
    final error = Exception('offline');
    when(() => storeService.identify('user-1')).thenThrow(error);
    manager.start();
    userIds
      ..add('user-1')
      ..add('user-2');
    await pumpEventQueue();

    verify(
      () => crashlyticsService.recordError(
        exception: error,
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ).called(1);
    verify(() => storeService.identify('user-2')).called(1);
  });
}
