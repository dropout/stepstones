import 'package:auth/src/public/types/auth_public_failure.dart';
import 'package:core/core.dart';

typedef AuthSignin = ({String userId, bool isFirstSignin});
typedef AuthSession = ({bool isAuthenticated, String? userId});

/// Authentication entry point for other modules.
///
/// Every fallible method returns its expected failures as [Err];
/// anything thrown is a bug.
abstract interface class AuthPublicApi {

  /// Emits the current session and every change; it has no expected failures.
  Stream<AuthSession> get authSessionStream;

  Future<Result<AuthSignin, AuthPublicSignInFailure>> signInWithApple();
  Future<Result<AuthSignin, AuthPublicSignInFailure>> signInWithGoogle();

  /// Confirms the signed-in user's identity before a sensitive operation, 
  /// without changing auth state.
  ///
  /// Returns [AuthPublicReauthenticationUserMismatch] when a
  /// different account is chosen.
  Future<Result<void, AuthPublicReauthenticationFailure>> reauthenticateWithApple();
  Future<Result<void, AuthPublicReauthenticationFailure>> reauthenticateWithGoogle();

  /// Returns the new user's id, or why the account could not be created.
  Future<Result<String, AuthPublicSignUpFailure>> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });
  /// Returns the signed-in user's id, or [AuthPublicInvalidCredentials] for a wrong email or password.
  Future<Result<String, AuthPublicEmailSignInFailure>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Result<void, AuthPublicSignOutFailure>> signOut();
  /// Returns [AuthPublicRequiresRecentLogin] when the user must reauthenticate first.
  Future<Result<void, AuthPublicDeleteUserFailure>> deleteUser();

}
