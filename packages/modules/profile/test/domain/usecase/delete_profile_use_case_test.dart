import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:profile/src/domain/failure/auth_failure.dart';
import 'package:profile/src/domain/service/profile_auth_port.dart';
import 'package:profile/src/domain/usecase/delete_profile_use_case.dart';

import '../../profile_mock_definitions.dart';

void main() {
  late MockProfileAuthPort authService;
  late DeleteProfileUseCase useCase;

  setUpAll(() => registerFallbackValue(ReauthProvider.google));

  setUp(() {
    authService = MockProfileAuthPort();

    useCase = DeleteProfileUseCase(authPort: authService);
  });

  group('DeleteProfileUseCase.execute', () {
    test('returns Ok when user deletion succeeds', () async {
      when(() => authService.deleteUser()).thenAnswer((_) async => const Ok(null));
      when(() => authService.getAuthenticatedUserId()).thenAnswer((_) async => 'user123');

      final result = await useCase.execute();

      expect(result, const Ok<void, AuthFailure>(null));
      verify(() => authService.deleteUser()).called(1);
    });

    test('returns auth required when deletion requires recent login', () async {
      when(() => authService.getAuthenticatedUserId()).thenAnswer((_) async => 'user123');
      when(() => authService.deleteUser()).thenAnswer((_) async => const Err(RecentLoginRequired()));

      final result = await useCase.execute();

      expect(result, const Err<void, AuthFailure>(RecentLoginRequired()));
      verify(() => authService.deleteUser()).called(1);
    });

    test('returns other deletion failures as unknown with the cause and stack trace', () async {
      final cause = Exception('network-error');
      final trace = StackTrace.current;
      when(() => authService.getAuthenticatedUserId()).thenAnswer((_) async => 'user123');
      when(() => authService.deleteUser()).thenAnswer((_) async => Err(UnknownAuthFailure(cause), trace));

      final result = await useCase.execute() as Err<void, AuthFailure>;

      expect(result.error, isA<UnknownAuthFailure>().having((f) => f.cause, 'cause', same(cause)));
      expect(result.stackTrace, same(trace));
    });

    test('returns notSignedIn without deleting when nobody is signed in', () async {
      when(() => authService.getAuthenticatedUserId()).thenAnswer((_) async => null);

      final result = await useCase.execute(reauthenticateWith: ReauthProvider.google);

      expect(result, const Err<void, AuthFailure>(NotSignedIn()));
      verifyNever(() => authService.reauthenticate(any()));
      verifyNever(() => authService.deleteUser());
    });
  });

  group('DeleteProfileUseCase.execute with reauthentication', () {
    setUp(() {
      when(() => authService.getAuthenticatedUserId()).thenAnswer((_) async => 'user123');
      when(() => authService.deleteUser()).thenAnswer((_) async => const Ok(null));
    });

    test('reauthenticates before deleting the account', () async {
      when(() => authService.reauthenticate(any())).thenAnswer((_) async => const Ok(null));

      final result = await useCase.execute(reauthenticateWith: ReauthProvider.apple);

      expect(result, const Ok<void, AuthFailure>(null));
      verifyInOrder([() => authService.reauthenticate(ReauthProvider.apple), () => authService.deleteUser()]);
    });

    test('deletes nothing when the user confirms with a different account', () async {
      when(() => authService.reauthenticate(any())).thenAnswer((_) async => const Err(AccountMismatch()));

      final result = await useCase.execute(reauthenticateWith: ReauthProvider.google);

      expect(result, const Err<void, AuthFailure>(AccountMismatch()));
      verifyNever(() => authService.deleteUser());
    });

    test('deletes nothing when the user cancels reauthentication', () async {
      when(() => authService.reauthenticate(any())).thenAnswer((_) async => const Err(ReauthenticationCancelled()));

      final result = await useCase.execute(reauthenticateWith: ReauthProvider.google);

      expect(result, const Err<void, AuthFailure>(ReauthenticationCancelled()));
      verifyNever(() => authService.deleteUser());
    });

    test('deletes nothing when reauthentication fails unexpectedly', () async {
      final cause = Exception('network-error');
      when(() => authService.reauthenticate(any())).thenAnswer((_) async => Err(UnknownAuthFailure(cause)));

      final result = await useCase.execute(reauthenticateWith: ReauthProvider.google) as Err<void, AuthFailure>;

      expect(result.error, isA<UnknownAuthFailure>().having((f) => f.cause, 'cause', same(cause)));
      verifyNever(() => authService.deleteUser());
    });

    test('does not reauthenticate when no provider is given', () async {
      await useCase.execute();

      verifyNever(() => authService.reauthenticate(any()));
    });
  });
}
