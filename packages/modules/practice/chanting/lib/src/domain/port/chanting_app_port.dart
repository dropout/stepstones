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
}
