/// Auth information the support domain needs from the auth module.
abstract interface class SupportAuthPort {
  /// Emits the signed-in user's id, or null when signed out, starting with the current session.
  Stream<String?> get signedInUserIdStream;
}
