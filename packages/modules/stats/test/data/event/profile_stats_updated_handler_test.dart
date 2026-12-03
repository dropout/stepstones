import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/profile.dart';
import 'package:stats/src/data/event/profile_stats_updated_handler.dart';
import 'package:stats/src/domain/entity/stats_session_entity.dart';

import '../../stats_mock_definitions.dart';

void main() {
  late StreamController<ProfileStatsUpdatedEvent> controller;
  late MockAppEventBus bus;
  late MockLogSessionStatsUseCase useCase;
  late MockCrashlyticsService crashlytics;
  late ProfileStatsUpdatedHandler handler;

  final startTime = DateTime(2026, 1, 10, 7);
  final expectedSession = StatsSessionEntity(
    id: 'session-1',
    type: StatsSessionEntityType.chanting,
    startTime: startTime,
    endTime: startTime.add(const Duration(minutes: 20)),
    duration: const Duration(minutes: 20),
  );

  ProfileStatsUpdatedEvent event({int streak = 4}) => ProfileStatsUpdatedEvent(
    profileId: 'profile-1',
    session: ProfileSession(
      id: 'session-1',
      type: ProfileSessionType.chanting,
      startTime: startTime,
      endTime: startTime.add(const Duration(minutes: 20)),
      duration: const Duration(minutes: 20),
    ),
    change: SessionStatsChange(
      sessionId: 'session-1',
      before: const ProfileStatsReport(),
      after: ProfileStatsReport(
        consecutiveDays: ConsecutiveDays(current: streak, longest: streak),
      ),
      appliedAt: startTime,
    ),
    timestamp: startTime,
  );

  setUpAll(() {
    registerFallbackValue(expectedSession);
  });

  setUp(() {
    controller = StreamController<ProfileStatsUpdatedEvent>.broadcast();
    bus = MockAppEventBus();
    useCase = MockLogSessionStatsUseCase();
    crashlytics = MockCrashlyticsService();
    when(() => bus.on<ProfileStatsUpdatedEvent>()).thenAnswer((_) => controller.stream);
    handler = ProfileStatsUpdatedHandler(
      eventBus: bus,
      logSessionStatsUseCase: useCase,
      crashlyticsService: crashlytics,
    );
  });

  tearDown(() async {
    await handler.stop();
    await controller.close();
  });

  test('maps the session and passes the streak after the change', () async {
    when(
      () => useCase.execute(any(), any(), consecutiveDaysCount: any(named: 'consecutiveDaysCount')),
    ).thenAnswer((_) async {});

    handler.start();
    controller.add(event(streak: 7));
    await pumpEventQueue();

    verify(
      () => useCase.execute('profile-1', expectedSession, consecutiveDaysCount: 7),
    ).called(1);
  });

  test('records errors and keeps handling later events', () async {
    final error = Exception('write failed');
    var calls = 0;
    when(
      () => useCase.execute(any(), any(), consecutiveDaysCount: any(named: 'consecutiveDaysCount')),
    ).thenAnswer((_) async {
      if (calls++ == 0) throw error;
    });

    handler.start();
    controller
      ..add(event())
      ..add(event());
    await pumpEventQueue();

    verify(
      () => crashlytics.recordError(
        exception: error,
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ).called(1);
    expect(calls, 2);
  });

  test('stop cancels the subscription', () async {
    when(
      () => useCase.execute(any(), any(), consecutiveDaysCount: any(named: 'consecutiveDaysCount')),
    ).thenAnswer((_) async {});

    handler.start();
    await handler.stop();
    controller.add(event());
    await pumpEventQueue();

    verifyNever(
      () => useCase.execute(any(), any(), consecutiveDaysCount: any(named: 'consecutiveDaysCount')),
    );
  });
}
