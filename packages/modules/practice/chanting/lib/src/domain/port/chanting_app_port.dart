import 'package:core/core.dart';

/// Profile data needed to show the user's presence.
typedef PresenceProfile = ({
  String id,
  String firstName,
  String lastName,
  bool usePresenceFeature,
  String? photoBlurhash,
  Location? location,
});

/// A port to interact with the rest of the application
abstract interface class ChantingAppPort {
  Future<({String? userId, bool isAuthenticated})> getAuthSession();
  Future<PresenceProfile> getPresenceProfile(String profileId, {bool preferCache = false});
  Future<void> showPresence({
    required String profileId,
    required String firstName,
    required String lastName,
    required DateTime startedAt,
    String? photoBlurhash,
    Location? location,
  });

  /// Announces a finished session to the rest of the app.
  Future<void> publishSessionCompleted({
    required String sessionId,
    required String profileId,
    required DateTime startTime,
    required DateTime endTime,
    required Duration duration,
    required List<String> completedChantIds,
  });
}
