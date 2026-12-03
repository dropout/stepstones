import 'package:app_events/app_events.dart';
import 'package:auth/auth.dart';
import 'package:chanting/src/data/service/default_chanting_app_port.dart';
import 'package:clock/clock.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';

class _MockAuth extends Mock implements AuthPublicApi {}

class _MockProfile extends Mock implements ProfilePublicApi {}

class _MockSocial extends Mock implements SocialPublicApi {}

void main() {
  setUpAll(
    () => registerFallbackValue(
      SessionCompletedEvent(
        sessionId: 's',
        profileId: 'p',
        type: SessionType.chanting,
        startTime: DateTime(2026),
        endTime: DateTime(2026),
        duration: Duration.zero,
        timestamp: DateTime(2026),
      ),
    ),
  );

  test('publishSessionCompleted maps to a chanting SessionCompletedEvent', () async {
    final bus = MockAppEventBus();
    final port = DefaultChantingAppPort(
      eventBus: bus,
      authPublicApi: _MockAuth(),
      profilePublicApi: _MockProfile(),
      socialPublicApi: _MockSocial(),
    );
    final start = DateTime(2026, 1, 1, 10);
    final end = DateTime(2026, 1, 1, 10, 5);
    final now = DateTime(2026, 1, 1, 11);

    await withClock(
      Clock.fixed(now),
      () => port.publishSessionCompleted(
        sessionId: 'sid',
        profileId: 'user',
        startTime: start,
        endTime: end,
        duration: const Duration(minutes: 5),
        completedChantIds: const ['a'],
      ),
    );

    final event =
        verify(() => bus.publish<SessionCompletedEvent>(captureAny())).captured.single as SessionCompletedEvent;
    expect(event.sessionId, 'sid');
    expect(event.profileId, 'user');
    expect(event.type, SessionType.chanting);
    expect(event.startTime, start);
    expect(event.endTime, end);
    expect(event.duration, const Duration(minutes: 5));
    expect(event.completedChantIds, ['a']);
    expect(event.timestamp, now);
  });
}
