import 'package:profile/src/public/model/profile.dart';
import 'package:profile/src/public/model/session_stats_change.dart';

abstract interface class ProfilePublicApi {
  Future<Profile> getProfile(String profileId, {bool preferCache = false});
  Stream<Profile> getProfileStream(String profileId, {bool filterCached = false});

  /// Emits null until the session has been applied to the profile's stats.
  Stream<SessionStatsChange?> watchSessionStatsChange(String profileId, String sessionId);
}
