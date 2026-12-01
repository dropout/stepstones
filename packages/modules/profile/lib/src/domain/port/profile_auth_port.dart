import 'package:core/core.dart';
import 'package:profile/src/domain/failure/auth_failure.dart';

/// Sign-in providers the user can confirm their identity with.
enum ReauthProvider { google, apple }

/// Auth operations the profile domain needs from the auth module.
abstract interface class ProfileAuthPort {
  /// Returns the signed-in user's id, or null when not authenticated.
  Future<String?> getAuthenticatedUserId();

  /// Confirms the signed-in user's identity without changing who is signed in.
  Future<Result<void, ReauthenticationFailure>> reauthenticate(ReauthProvider provider);

  /// Deletes the signed-in user's account.
  Future<Result<void, AccountDeletionFailure>> deleteUser();
}
