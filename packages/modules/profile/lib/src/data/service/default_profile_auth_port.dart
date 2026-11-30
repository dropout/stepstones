import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:profile/src/domain/service/profile_auth_port.dart';

class DefaultProfileAuthPort implements ProfileAuthPort {
  final AuthPublicApi authApi;

  const DefaultProfileAuthPort({required this.authApi});

  @override
  Future<String?> getAuthenticatedUserId() async {
    final session = await authApi.authSessionStream.first;
    return session.isAuthenticated ? session.userId : null;
  }

  @override
  Future<void> reauthenticate(ReauthProvider provider) async {
    final result = switch (provider) {
      ReauthProvider.google => await authApi.reauthenticateWithGoogle(),
      ReauthProvider.apple => await authApi.reauthenticateWithApple(),
    };
    switch (result) {
      case Ok():
        return;
      case Err(error: AuthPublicSignInCancelled()):
        throw const ReauthenticationCancelled();
      case Err(error: AuthPublicReauthenticationUserMismatch()):
        throw const ReauthenticationAccountMismatch();
      case Err(error: final AuthPublicUnknownFailure failure, :final stackTrace):
        // DeleteProfileUseCase rethrows unexpected failures, so keep them throwing with their origin.
        Error.throwWithStackTrace(failure, stackTrace ?? StackTrace.current);
    }
  }

  @override
  Future<void> deleteUser() async {
    switch (await authApi.deleteUser()) {
      case Ok():
        return;
      case Err(error: AuthPublicRequiresRecentLogin()):
        throw const RecentLoginRequired();
      case Err(error: final AuthPublicUnknownFailure failure, :final stackTrace):
        // DeleteProfileUseCase rethrows unexpected failures, so keep them throwing with their origin.
        Error.throwWithStackTrace(failure, stackTrace ?? StackTrace.current);
    }
  }
}
