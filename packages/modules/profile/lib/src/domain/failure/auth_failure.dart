/// Expected failures of the auth operations profile use cases rely on.
sealed class AuthFailure {}

/// Failures of confirming the signed-in user's identity.
sealed class ReauthenticationFailure implements AuthFailure {}

/// Failures of deleting the signed-in user's account.
sealed class AccountDeletionFailure implements AuthFailure {}

/// Nobody is signed in.
final class NotSignedIn implements AuthFailure {
  const new();
}

/// The user cancelled the reauthentication prompt.
final class ReauthenticationCancelled implements ReauthenticationFailure {
  const new();
}

/// The user confirmed with a different account than the signed-in one.
final class AccountMismatch implements ReauthenticationFailure {
  const new();
}

/// The operation needs a recent sign-in first.
final class RecentLoginRequired implements AccountDeletionFailure {
  const new();
}

/// Any other auth failure; [cause] is kept for crash reports.
final class UnknownAuthFailure implements ReauthenticationFailure, AccountDeletionFailure {
  final Object cause;

  const UnknownAuthFailure(this.cause);
}
