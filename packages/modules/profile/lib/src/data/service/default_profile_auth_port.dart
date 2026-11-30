import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:profile/src/domain/failure/auth_failure.dart';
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
  Future<Result<void, ReauthenticationFailure>> reauthenticate(ReauthProvider provider) async {
    final result = switch (provider) {
      ReauthProvider.google => await authApi.reauthenticateWithGoogle(),
      ReauthProvider.apple => await authApi.reauthenticateWithApple(),
    };
    return result.mapError<ReauthenticationFailure>(
      (failure) => switch (failure) {
        AuthPublicSignInCancelled() => const ReauthenticationCancelled(),
        AuthPublicReauthenticationUserMismatch() => const AccountMismatch(),
        AuthPublicUnknownFailure(:final cause) => UnknownAuthFailure(cause ?? failure),
      },
    );
  }

  @override
  Future<Result<void, AccountDeletionFailure>> deleteUser() async =>
      (await authApi.deleteUser()).mapError<AccountDeletionFailure>(
        (failure) => switch (failure) {
          AuthPublicRequiresRecentLogin() => const RecentLoginRequired(),
          AuthPublicUnknownFailure(:final cause) => UnknownAuthFailure(cause ?? failure),
        },
      );
}
