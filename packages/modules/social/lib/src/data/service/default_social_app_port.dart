import 'package:firebase_provider/firebase_provider.dart';

import 'package:social/src/domain/port/social_app_port.dart';

const String presenceRetentionHoursKey = 'presence_retention_hours';

class DefaultSocialAppPort({
  /// Used to read the remotely configured presence retention.
  required final FirebaseRemoteConfig remoteConfig,
}) implements SocialAppPort {

  @override
  Future<Duration?> getPresenceRetention() async {
    // getInt returns 0 for a missing or non-numeric value.
    final hours = remoteConfig.getInt(presenceRetentionHoursKey);
    return hours > 0 ? Duration(hours: hours) : null;
  }
}
