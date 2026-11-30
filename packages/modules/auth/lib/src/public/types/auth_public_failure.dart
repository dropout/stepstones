/// Failures thrown by [AuthPublicApi], modelled by how callers react to them.
sealed class AuthPublicFailure implements Exception {
  final String message;

  /// The internal error this failure was mapped from, kept for diagnostics.
  final Object? cause;

  const AuthPublicFailure(this.message, {this.cause});

  @override
  String toString() => '$runtimeType: $message';
}

/// Failures a sign-in can return;
/// switch over it to handle every case.
sealed class AuthPublicSignInFailure {
  String get message;
  Object? get cause;
}

/// Failures an email and password sign-in can return;
/// switch over it to handle every case.
sealed class AuthPublicEmailSignInFailure {
  String get message;
  Object? get cause;
}

/// Failures an email and password sign-up can return; switch over it to handle every case.
sealed class AuthPublicSignUpFailure {
  String get message;
  Object? get cause;
}

/// Failures a sign-out can return; only unknown failures are expected today.
sealed class AuthPublicSignOutFailure {
  String get message;
  Object? get cause;
}

/// Failures a reauthentication can return; 
/// switch over it to handle every case.
sealed class AuthPublicReauthenticationFailure {
  String get message;
  Object? get cause;
}

/// Failures a user deletion can return;
/// switch over it to handle every case.
sealed class AuthPublicDeleteUserFailure {
  String get message;
  Object? get cause;
}

/// The operation needs a recent sign-in;
/// reauthenticate and try again.
final class AuthPublicRequiresRecentLogin extends AuthPublicFailure implements AuthPublicDeleteUserFailure {
  const AuthPublicRequiresRecentLogin(super.message, {super.cause});
}

/// The user reauthenticated with a different account than the signed-in one.
final class AuthPublicReauthenticationUserMismatch extends AuthPublicFailure
    implements AuthPublicReauthenticationFailure {
  const AuthPublicReauthenticationUserMismatch(super.message, {super.cause});
}

/// The email or password does not match an account.
final class AuthPublicInvalidCredentials extends AuthPublicFailure implements AuthPublicEmailSignInFailure {
  const AuthPublicInvalidCredentials(super.message, {super.cause});
}

/// An account already exists for the email.
final class AuthPublicEmailAlreadyInUse extends AuthPublicFailure implements AuthPublicSignUpFailure {
  const AuthPublicEmailAlreadyInUse(super.message, {super.cause});
}

/// The password does not meet the strength requirements.
final class AuthPublicWeakPassword extends AuthPublicFailure implements AuthPublicSignUpFailure {
  const AuthPublicWeakPassword(super.message, {super.cause});
}

/// The email address is malformed.
final class AuthPublicInvalidEmail extends AuthPublicFailure implements AuthPublicSignUpFailure {
  const AuthPublicInvalidEmail(super.message, {super.cause});
}

/// The user dismissed the sign-in or reauthentication prompt.
final class AuthPublicSignInCancelled extends AuthPublicFailure
    implements AuthPublicSignInFailure, AuthPublicReauthenticationFailure {
  const AuthPublicSignInCancelled(super.message, {super.cause});
}

/// Any other failure; inspect [cause] for details.
final class AuthPublicUnknownFailure extends AuthPublicFailure
    implements AuthPublicSignInFailure,
    AuthPublicEmailSignInFailure,
    AuthPublicSignUpFailure,
    AuthPublicSignOutFailure,
    AuthPublicReauthenticationFailure,
    AuthPublicDeleteUserFailure {
  const AuthPublicUnknownFailure(super.message, {super.cause});
}
