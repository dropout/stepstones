/// Expected failures of the auth operations profile use cases rely on.
sealed class AuthFailure;

/// Failures of confirming the signed-in user's identity.
sealed class ReauthenticationFailure implements AuthFailure;

/// Failures of deleting the signed-in user's account.
sealed class AccountDeletionFailure implements AuthFailure;

/// Nobody is signed in.
final class const NotSignedIn() implements AuthFailure;

/// The user cancelled the reauthentication prompt.
final class const ReauthenticationCancelled() implements ReauthenticationFailure;

/// The user confirmed with a different account than the signed-in one.
final class const AccountMismatch() implements ReauthenticationFailure;

/// The operation needs a recent sign-in first.
final class const RecentLoginRequired() implements AccountDeletionFailure;

/// Any other auth failure; [cause] is kept for crash reports.
final class const UnknownAuthFailure(final Object cause) implements ReauthenticationFailure, AccountDeletionFailure;
