import 'dart:async';

import 'package:app_events/app_events.dart';
import 'package:core/core.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/data/event/session_completed_handler.dart';
import 'package:profile/src/domain/entity/profile_session_entity.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';
import 'package:profile/src/public/event/profile_stats_updated_event.dart';
import 'package:profile/src/public/model/profile_session.dart';

import '../../profile_mock_definitions.dart';

void main() {
  late DefaultAppEventBus bus;
  late MockApplySessionToProfileUseCase useCase;
  late MockCrashlyticsService crashlytics;
  late SessionCompletedHandler handler;
  late List<ProfileStatsUpdatedEvent> published;

  final now = DateTime(2026, 2, 1, 12);

  SessionCompletedEvent event({String id = 'session-1', SessionType type = SessionType.timer}) => SessionCompletedEvent(
    sessionId: id,
    profileId: 'profile-1',
    type: type,
    startTime: DateTime(2026, 2, 1, 7),
    endTime: DateTime(2026, 2, 1, 7, 20),
    duration: const Duration(minutes: 20),
    timestamp: now,
  );

  ProfileSessionEntity entityFor(SessionCompletedEvent e, ProfileSessionEntityType type) => ProfileSessionEntity(
    id: e.sessionId,
    type: type,
    startTime: e.startTime,
    endTime: e.endTime,
    duration: e.duration,
  );

  Future<void> pump() => Future<void>.delayed(Duration.zero);

  setUpAll(() {
    registerFallbackValue(entityFor(event(), ProfileSessionEntityType.sitting));
  });

  setUp(() {
    bus = DefaultAppEventBus();
    useCase = MockApplySessionToProfileUseCase();
    crashlytics = MockCrashlyticsService();
    published = [];
    bus.on<ProfileStatsUpdatedEvent>().listen(published.add);
    handler = SessionCompletedHandler(
      eventBus: bus,
      applySessionToProfileUseCase: useCase,
      crashlyticsService: crashlytics,
      now: () => now,
    );
  });

  tearDown(() => handler.stop());

  SessionStatsChangeEntity change(String sessionId) {
    final stats = Faker().createProfileStatsReportEntity();
    return SessionStatsChangeEntity(
      sessionId: sessionId,
      before: stats,
      after: stats.copyWith(completedSessionsCount: 1),
      appliedAt: now,
    );
  }

  test('publishes ProfileStatsUpdatedEvent when the session was applied', () async {
    final e = event();
    when(() => useCase.execute('profile-1', entityFor(e, ProfileSessionEntityType.sitting)))
        .thenAnswer((_) async => change(e.sessionId));
    handler.start();

    bus.publish(e);
    await pump();

    expect(published, hasLength(1));
    expect(published.single.profileId, 'profile-1');
    expect(published.single.session.type, ProfileSessionType.sitting);
    expect(published.single.session.id, e.sessionId);
    expect(published.single.change.sessionId, e.sessionId);
    expect(published.single.timestamp, now);
  });

  test('maps chanting sessions', () async {
    final e = event(type: SessionType.chanting);
    when(() => useCase.execute('profile-1', entityFor(e, ProfileSessionEntityType.chanting)))
        .thenAnswer((_) async => change(e.sessionId));
    handler.start();

    bus.publish(e);
    await pump();

    expect(published.single.session.type, ProfileSessionType.chanting);
  });

  test('publishes nothing when the session was skipped', () async {
    when(() => useCase.execute(any(), any())).thenAnswer((_) async => null);
    handler.start();

    bus.publish(event());
    await pump();

    verify(() => useCase.execute(any(), any())).called(1);
    expect(published, isEmpty);
  });

  test('records errors, publishes nothing and keeps handling later events', () async {
    final error = StateError('cold cache');
    final good = event(id: 'session-2');
    when(() => useCase.execute('profile-1', entityFor(event(), ProfileSessionEntityType.sitting))).thenThrow(error);
    when(() => useCase.execute('profile-1', entityFor(good, ProfileSessionEntityType.sitting)))
        .thenAnswer((_) async => change(good.sessionId));
    when(
      () => crashlytics.recordError(
        exception: any(named: 'exception'),
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ).thenReturn(null);
    handler.start();

    bus.publish(event());
    bus.publish(good);
    await pump();
    await pump();

    verify(
      () => crashlytics.recordError(
        exception: error,
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ).called(1);
    expect(published.map((e) => e.session.id), ['session-2']);
  });

  test('processes events one at a time', () async {
    final first = Completer<SessionStatsChangeEntity?>();
    final e1 = event(id: 'a');
    final e2 = event(id: 'b');
    when(() => useCase.execute('profile-1', entityFor(e1, ProfileSessionEntityType.sitting)))
        .thenAnswer((_) => first.future);
    when(() => useCase.execute('profile-1', entityFor(e2, ProfileSessionEntityType.sitting)))
        .thenAnswer((_) async => change('b'));
    handler.start();

    bus.publish(e1);
    bus.publish(e2);
    await pump();
    verify(() => useCase.execute('profile-1', entityFor(e1, ProfileSessionEntityType.sitting))).called(1);
    verifyNever(() => useCase.execute('profile-1', entityFor(e2, ProfileSessionEntityType.sitting)));

    first.complete(change('a'));
    await pump();
    await pump();

    expect(published.map((e) => e.session.id), ['a', 'b']);
  });

  test('stop cancels the subscription', () async {
    when(() => useCase.execute(any(), any())).thenAnswer((_) async => null);
    handler.start();
    await handler.stop();

    bus.publish(event());
    await pump();

    verifyNever(() => useCase.execute(any(), any()));
  });
}
