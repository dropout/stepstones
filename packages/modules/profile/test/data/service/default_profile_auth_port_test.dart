import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/data/service/default_profile_auth_port.dart';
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

      await port.reauthenticate(ReauthProvider.google);

      verify(() => authApi.reauthenticateWithGoogle()).called(1);
      verifyNever(() => authApi.signInWithGoogle());
    });

    test('reauthenticates with Apple', () async {
      when(() => authApi.reauthenticateWithApple()).thenAnswer((_) async => const Ok(null));

      await port.reauthenticate(ReauthProvider.apple);

      verify(() => authApi.reauthenticateWithApple()).called(1);
    });

    test('maps a cancelled prompt to ReauthenticationCancelled', () {
      when(() => authApi.reauthenticateWithGoogle())
          .thenAnswer((_) async => const Err(AuthPublicSignInCancelled('cancelled')));

      expect(() => port.reauthenticate(ReauthProvider.google), throwsA(isA<ReauthenticationCancelled>()));
    });

    test('maps a different account to ReauthenticationAccountMismatch', () {
      when(() => authApi.reauthenticateWithGoogle())
          .thenAnswer((_) async => const Err(AuthPublicReauthenticationUserMismatch('different account')));

      expect(() => port.reauthenticate(ReauthProvider.google), throwsA(isA<ReauthenticationAccountMismatch>()));
    });

    test('throws other failures with their original stack trace', () async {
      final trace = StackTrace.current;
      when(() => authApi.reauthenticateWithGoogle())
          .thenAnswer((_) async => Err(const AuthPublicUnknownFailure('network'), trace));

      Object? error;
      StackTrace? stackTrace;
      try {
        await port.reauthenticate(ReauthProvider.google);
      } catch (e, s) {
        (error, stackTrace) = (e, s);
      }

      expect(error, isA<AuthPublicUnknownFailure>());
      expect(stackTrace.toString(), trace.toString());
    });
  });
  group('deleteUser', () {
    test('deletes the user', () async {
      when(() => authApi.deleteUser()).thenAnswer((_) async => const Ok(null));

      await port.deleteUser();

      verify(() => authApi.deleteUser()).called(1);
    });

    test('maps a required recent login to RecentLoginRequired', () {
      when(() => authApi.deleteUser())
          .thenAnswer((_) async => const Err(AuthPublicRequiresRecentLogin('recent login')));

      expect(port.deleteUser, throwsA(isA<RecentLoginRequired>()));
    });

    test('throws other failures', () {
      when(() => authApi.deleteUser()).thenAnswer((_) async => const Err(AuthPublicUnknownFailure('network')));

      expect(port.deleteUser, throwsA(isA<AuthPublicUnknownFailure>()));
    });
  });
}
