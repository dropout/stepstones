/// A port to use features of the rest of the application.
abstract interface class SocialAppPort {
  /// How long a presence entry is kept, or null when not configured remotely.
  Future<Duration?> getPresenceRetention();
}
