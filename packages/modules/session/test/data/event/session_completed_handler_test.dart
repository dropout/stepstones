import 'package:app_events/app_events.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:session/src/data/event/session_completed_handler.dart';
import 'package:session/src/domain/entity/session_entity.dart';

import '../../session_mock_definitions.dart';

void main() {
  late DefaultAppEventBus bus;
  late MockRecordCompletedSessionUseCase useCase;
  late MockCrashlyticsService crashlytics;
  late SessionCompletedHandler handler;

  final event = SessionCompletedEvent(
    sessionId: 'session-1',
    profileId: 'profile-1',
    type: SessionType.chanting,
    startTime: DateTime(2026, 1, 2, 10),
    endTime: DateTime(2026, 1, 2, 10, 20),
    duration: const Duration(minutes: 20),
    completedChantIds: const ['chant-1'],
    timestamp: DateTime(2026, 1, 2, 10, 20),
  );

  setUpAll(() {
    registerFallbackValue(
      SessionEntity(
        id: '',
        type: .timer,
        startTime: DateTime(2026),
        endTime: DateTime(2026),
        duration: Duration.zero,
      ),
    );
  });

  setUp(() {
    bus = DefaultAppEventBus();
    useCase = MockRecordCompletedSessionUseCase();
    crashlytics = MockCrashlyticsService();
    handler = SessionCompletedHandler(
      eventBus: bus,
      recordCompletedSessionUseCase: useCase,
      crashlyticsService: crashlytics,
    );
  });

  tearDown(() => handler.stop());

  test('maps the event to a session and records it', () async {
    when(() => useCase.execute(any(), any())).thenAnswer((_) async {});
    handler.start();

    bus.publish(event);
    await Future<void>.delayed(Duration.zero);

    final session = verify(() => useCase.execute('profile-1', captureAny())).captured.single as SessionEntity;
    expect(session.id, 'session-1');
    expect(session.type, SessionEntityType.chanting);
    expect(session.duration, const Duration(minutes: 20));
    expect(session.completedChantIds, ['chant-1']);
  });

  test('records errors instead of throwing into the bus', () async {
    when(() => useCase.execute(any(), any())).thenThrow(StateError('boom'));
    handler.start();

    bus.publish(event);
    await Future<void>.delayed(Duration.zero);

    verify(
      () => crashlytics.recordError(
        exception: any(named: 'exception'),
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ).called(1);
  });

  test('stop cancels the subscription', () async {
    when(() => useCase.execute(any(), any())).thenAnswer((_) async {});
    handler.start();
    await handler.stop();

    bus.publish(event);
    await Future<void>.delayed(Duration.zero);

    verifyNever(() => useCase.execute(any(), any()));
  });
}
