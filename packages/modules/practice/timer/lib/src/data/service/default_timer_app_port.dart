import 'package:app_events/app_events.dart';
import 'package:auth/auth.dart';
import 'package:clock/clock.dart';
import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';
import 'package:timer/src/domain/port/timer_app_port.dart';

class DefaultTimerAppPort({
  /// Used to check if the user is authenticated and get the user's ID.
  required final AuthPublicApi authPublicApi,
  /// Used to read the user's profile and get the user's settings.
  required final ProfilePublicApi profilePublicApi,
  /// Used to show the user's presence when the timer starts.
  required final SocialPublicApi socialPublicApi,
  /// Used to publish the session completed event.
  required final AppEventBus eventBus,
}) implements TimerAppPort {

  @override
  Future<({String? userId, bool isAuthenticated})> getAuthSession() async {
    final authSession = await authPublicApi.authSessionStream.first;
    return (userId: authSession.userId, isAuthenticated: authSession.isAuthenticated);
  }
      
  @override
  Future<PresenceProfile> getPresenceProfile(String profileId, {bool preferCache = false}) async {
    final profile = await profilePublicApi.getProfile(profileId, preferCache: preferCache);
    return (
      id: profile.id,
      firstName: profile.firstName,
      lastName: profile.lastName,
      usePresenceFeature: profile.settings.usePresenceFeature,
      photoBlurhash: profile.photoBlurhash,
      location: profile.location,
    );
  }

  @override
  Future<void> showPresence({
    required String profileId,
    required String firstName,
    required String lastName,    
    required DateTime startedAt,
    String? photoBlurhash,
    Location? location,
  }) async {
    await socialPublicApi.showPresence(
      profileId: profileId,
      firstName: firstName,
      lastName: lastName,
      photoBlurhash: photoBlurhash,
      location: location,
      startedAt: startedAt,
    );
  }

  @override
  Future<void> publishSessionCompleted({
    required String sessionId,
    required String profileId,
    required DateTime startTime,
    required DateTime endTime,
    required Duration duration,
  }) async {
    eventBus.publish(
      SessionCompletedEvent(
        sessionId: sessionId,
        profileId: profileId,
        type: SessionType.timer,
        startTime: startTime,
        endTime: endTime,
        duration: duration,
        timestamp: clock.now(),
      ),
    );
  }
}
