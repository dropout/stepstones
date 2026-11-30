/// Base of the failures [AuthPublicApi] returns, modelled by how callers react to them.
///
/// [cause] is the internal error this failure was mapped from, kept for diagnostics.
sealed class const AuthPublicFailure(final String message, {final Object? cause}) {
  @override
  String toString() => '$runtimeType: $message';
}

// Sign-in with a provider

/// Failures a sign-in can return;
/// switch over it to handle every case.
sealed class AuthPublicSignInFailure implements AuthPublicFailure;

// Reauthentication

/// Failures a reauthentication can return;
/// switch over it to handle every case.
sealed class AuthPublicReauthenticationFailure implements AuthPublicFailure;

/// The user reauthenticated with a different account than the signed-in one.
final class const AuthPublicReauthenticationUserMismatch(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicReauthenticationFailure;

// Email and password sign-in

/// Failures an email and password sign-in can return;
/// switch over it to handle every case.
sealed class AuthPublicEmailSignInFailure implements AuthPublicFailure;

/// The email or password does not match an account.
final class const AuthPublicInvalidCredentials(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicEmailSignInFailure;

// Email and password sign-up

/// Failures an email and password sign-up can return;
/// switch over it to handle every case.
sealed class AuthPublicSignUpFailure implements AuthPublicFailure;

/// An account already exists for the email.
final class const AuthPublicEmailAlreadyInUse(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicSignUpFailure;

/// The password does not meet the strength requirements.
final class const AuthPublicWeakPassword(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicSignUpFailure;

/// The email address is malformed.
final class const AuthPublicInvalidEmail(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicSignUpFailure;

// Sign-out

/// Failures a sign-out can return; only unknown failures are expected today.
sealed class AuthPublicSignOutFailure implements AuthPublicFailure;

// User deletion

/// Failures a user deletion can return;
/// switch over it to handle every case.
sealed class AuthPublicDeleteUserFailure implements AuthPublicFailure;

/// The operation needs a recent sign-in;
/// reauthenticate and try again.
final class const AuthPublicRequiresRecentLogin(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicDeleteUserFailure;

// Shared by several operations

/// The user dismissed the sign-in or reauthentication prompt.
final class const AuthPublicSignInCancelled(super.message, {super.cause})
    extends AuthPublicFailure
    implements AuthPublicSignInFailure, AuthPublicReauthenticationFailure;

/// Any other failure; inspect [cause] for details.
final class const AuthPublicUnknownFailure(super.message, {super.cause})
    extends AuthPublicFailure
    implements
        AuthPublicSignInFailure,
        AuthPublicEmailSignInFailure,
        AuthPublicSignUpFailure,
        AuthPublicSignOutFailure,
        AuthPublicReauthenticationFailure,
        AuthPublicDeleteUserFailure;
