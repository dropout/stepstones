import 'package:app_events/app_events.dart';
import 'package:auth/auth.dart';
import 'package:chanting/src/domain/port/chanting_app_port.dart';
import 'package:clock/clock.dart';
import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';

class DefaultChantingAppPort implements ChantingAppPort {
  /// Used to check if the user is authenticated and get the user's ID.
  final AuthPublicApi authPublicApi;

  /// Used to read the user's profile and presence settings.
  final ProfilePublicApi profilePublicApi;

  /// Used to show the user's presence when chanting starts.
  final SocialPublicApi socialPublicApi;

  /// Used to publish the session completed event.
  final AppEventBus eventBus;

  const DefaultChantingAppPort({
    required this.eventBus,
    required this.authPublicApi,
    required this.profilePublicApi,
    required this.socialPublicApi,
  });

  @override
  Future<({String? userId, bool isAuthenticated})> getAuthSession() async {
    final authSession = await authPublicApi.authSessionStream.first;
    return (
      userId: authSession.userId,
      isAuthenticated: authSession.isAuthenticated,
    );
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
  }) => socialPublicApi.showPresence(
    profileId: profileId,
    firstName: firstName,
    lastName: lastName,
    photoBlurhash: photoBlurhash,
    location: location,
    startedAt: startedAt,
  );

  @override
  Future<void> publishSessionCompleted({
    required String sessionId,
    required String profileId,
    required DateTime startTime,
    required DateTime endTime,
    required Duration duration,
    required List<String> completedChantIds,
  }) async => eventBus.publish(
    SessionCompletedEvent(
      sessionId: sessionId,
      profileId: profileId,
      type: SessionType.chanting,
      startTime: startTime,
      endTime: endTime,
      duration: duration,
      completedChantIds: completedChantIds,
      timestamp: clock.now(),
    ),
  );
}
