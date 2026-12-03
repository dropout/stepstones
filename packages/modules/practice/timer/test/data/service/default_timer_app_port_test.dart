import 'package:app_events/app_events.dart';
import 'package:auth/auth.dart';
import 'package:clock/clock.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';
import 'package:timer/src/data/service/default_timer_app_port.dart';

class _MockAuthPublicApi extends Mock implements AuthPublicApi {}

class _MockProfilePublicApi extends Mock implements ProfilePublicApi {}

class _MockSocialPublicApi extends Mock implements SocialPublicApi {}

void main() {
  test('publishSessionCompleted publishes a timer SessionCompletedEvent', () async {
    final eventBus = MockAppEventBus();
    final port = DefaultTimerAppPort(
      authPublicApi: _MockAuthPublicApi(),
      profilePublicApi: _MockProfilePublicApi(),
      socialPublicApi: _MockSocialPublicApi(),
      eventBus: eventBus,
    );
    final now = DateTime(2026, 3, 1, 8, 10);
    final start = DateTime(2026, 3, 1, 8);

    await withClock(
      Clock.fixed(now),
      () => port.publishSessionCompleted(
        sessionId: 'session-1',
        profileId: 'user-1',
        startTime: start,
        endTime: now,
        duration: const Duration(minutes: 10),
      ),
    );

    verify(
      () => eventBus.publish(
        SessionCompletedEvent(
          sessionId: 'session-1',
          profileId: 'user-1',
          type: SessionType.timer,
          startTime: start,
          endTime: now,
          duration: const Duration(minutes: 10),
          timestamp: now,
        ),
      ),
    ).called(1);
  });
}
