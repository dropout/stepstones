import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/data/service/default_profile_auth_port.dart';
import 'package:profile/src/domain/failure/auth_failure.dart';
import 'package:profile/src/domain/service/profile_auth_port.dart';

import '../../profile_mock_definitions.dart';

void main() {
  late MockAuthPublicApi authApi;
  late DefaultProfileAuthPort port;

  setUp(() {
    authApi = MockAuthPublicApi();
    port = DefaultProfileAuthPort(authApi: authApi);
  });

  group('reauthenticate', () {
    test('reauthenticates with Google without signing in', () async {
      when(() => authApi.reauthenticateWithGoogle()).thenAnswer((_) async => const Ok(null));

      expect(await port.reauthenticate(ReauthProvider.google), isA<Ok<void, ReauthenticationFailure>>());
      verify(() => authApi.reauthenticateWithGoogle()).called(1);
      verifyNever(() => authApi.signInWithGoogle());
    });

    test('reauthenticates with Apple', () async {
      when(() => authApi.reauthenticateWithApple()).thenAnswer((_) async => const Ok(null));

      expect(await port.reauthenticate(ReauthProvider.apple), isA<Ok<void, ReauthenticationFailure>>());
      verify(() => authApi.reauthenticateWithApple()).called(1);
    });

    test('maps a cancelled prompt to ReauthenticationCancelled', () async {
      when(() => authApi.reauthenticateWithGoogle())
          .thenAnswer((_) async => const Err(AuthPublicSignInCancelled('cancelled')));

      expect(await port.reauthenticate(ReauthProvider.google), const Err<void, ReauthenticationFailure>(ReauthenticationCancelled()));
    });

    test('maps a different account to AccountMismatch', () async {
      when(() => authApi.reauthenticateWithGoogle())
          .thenAnswer((_) async => const Err(AuthPublicReauthenticationUserMismatch('different account')));

      expect(
        await port.reauthenticate(ReauthProvider.google),
        const Err<void, ReauthenticationFailure>(AccountMismatch()),
      );
    });

    test('maps other failures to an unknown failure with the cause and stack trace', () async {
      final cause = Exception('network');
      final trace = StackTrace.current;
      when(() => authApi.reauthenticateWithGoogle())
          .thenAnswer((_) async => Err(AuthPublicUnknownFailure('network', cause: cause), trace));

      final result = await port.reauthenticate(ReauthProvider.google) as Err<void, ReauthenticationFailure>;

      expect(result.error, isA<UnknownAuthFailure>().having((f) => f.cause, 'cause', same(cause)));
      expect(result.stackTrace, same(trace));
    });
  });

  group('deleteUser', () {
    test('deletes the user', () async {
      when(() => authApi.deleteUser()).thenAnswer((_) async => const Ok(null));

      expect(await port.deleteUser(), isA<Ok<void, AccountDeletionFailure>>());
      verify(() => authApi.deleteUser()).called(1);
    });

    test('maps a required recent login to RecentLoginRequired', () async {
      when(() => authApi.deleteUser())
          .thenAnswer((_) async => const Err(AuthPublicRequiresRecentLogin('recent login')));

      expect(await port.deleteUser(), const Err<void, AccountDeletionFailure>(RecentLoginRequired()));
    });

    test('maps other failures to an unknown failure, falling back to the auth failure as cause', () async {
      const failure = AuthPublicUnknownFailure('network');
      when(() => authApi.deleteUser()).thenAnswer((_) async => const Err(failure));

      final result = await port.deleteUser() as Err<void, AccountDeletionFailure>;

      expect(result.error, isA<UnknownAuthFailure>().having((f) => f.cause, 'cause', same(failure)));
    });
  });
}
