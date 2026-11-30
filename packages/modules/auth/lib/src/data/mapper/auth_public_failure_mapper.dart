import 'package:auth/src/data/datasource/auth/exception.dart';
import 'package:auth/src/public/types/auth_public_failure.dart';

/// Extension to map internal auth exceptions to public-facing failures.
/// Since each operation can have different failure types, this extension provides
/// mapping from internal exceptions to the appropriate operation specific 
/// public-facing failure.
extension AuthPublicFailureMapper on Object {
  AuthPublicFailure toPublicFailure() => switch (this) {
    final AuthPublicFailure failure => failure,
    SignInCancelled(:final msg) => AuthPublicSignInCancelled(msg, cause: this),
    ReauthenticationUserMismatch(:final msg) =>
      AuthPublicReauthenticationUserMismatch(msg, cause: this),
    _ => AuthPublicUnknownFailure(toString(), cause: this),
  };

  AuthPublicSignInFailure toSignInFailure() => switch (this) {
    SignInCancelled(:final msg) => AuthPublicSignInCancelled(msg, cause: this),
    _ => AuthPublicUnknownFailure(toString(), cause: this),
  };

  AuthPublicEmailSignInFailure toEmailSignInFailure() => switch (this) {
    InvalidCredentials(:final msg) => AuthPublicInvalidCredentials(msg, cause: this),
    _ => AuthPublicUnknownFailure(toString(), cause: this),
  };

  AuthPublicSignUpFailure toSignUpFailure() => switch (this) {
    EmailAlreadyInUse(:final msg) => AuthPublicEmailAlreadyInUse(msg, cause: this),
    WeakPassword(:final msg) => AuthPublicWeakPassword(msg, cause: this),
    InvalidEmail(:final msg) => AuthPublicInvalidEmail(msg, cause: this),
    _ => AuthPublicUnknownFailure(toString(), cause: this),
  };

  AuthPublicSignOutFailure toSignOutFailure() => AuthPublicUnknownFailure(toString(), cause: this);

  AuthPublicDeleteUserFailure toDeleteUserFailure() => switch (this) {
    RequiresRecentLogin(:final msg) => AuthPublicRequiresRecentLogin(msg, cause: this),
    _ => AuthPublicUnknownFailure(toString(), cause: this),
  };

  AuthPublicReauthenticationFailure toReauthenticationFailure() => switch (this) {
    SignInCancelled(:final msg) => AuthPublicSignInCancelled(msg, cause: this),
    ReauthenticationUserMismatch(:final msg) => AuthPublicReauthenticationUserMismatch(msg, cause: this),
    _ => AuthPublicUnknownFailure(toString(), cause: this),
  };
}
