import 'package:auth/auth.dart';
import 'package:auth/src/data/datasource/auth/exception.dart';
import 'package:auth/src/data/service/default_auth_public_api.dart';
import 'package:auth/src/domain/repository/auth_repository.dart';
import 'package:auth/src/domain/usecase/sign_in_with_auth_provider_use_case.dart';
import 'package:auth/src/domain/usecase/sign_in_with_email_and_password_use_case.dart';
import 'package:auth/src/domain/usecase/sign_out_use_case.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockSigninUseCase extends Mock implements SigninWithAuthProviderUseCase {}

class _MockEmailSigninUseCase extends Mock implements SignInWithEmailAndPasswordUseCase {}

class _MockSignoutUseCase extends Mock implements SignoutUseCase {}

void main() {
  late _MockAuthRepository repository;
  late DefaultAuthPublicApi api;

  setUp(() {
    repository = _MockAuthRepository();
    api = DefaultAuthPublicApi(
      authRepository: repository,
      signInWithAuthProviderUseCase: _MockSigninUseCase(),
      signInWithEmailAndPasswordUseCase: _MockEmailSigninUseCase(),
      signOutUseCase: _MockSignoutUseCase(),
    );
  });

  test('returns Ok when the user is deleted', () async {
    when(() => repository.deleteUser()).thenAnswer((_) async {});

    expect(await api.deleteUser(), isA<Ok<void, AuthPublicDeleteUserFailure>>());
  });

  test('returns a required recent login as Err', () async {
    when(() => repository.deleteUser()).thenThrow(const RequiresRecentLogin('recent login'));

    final result = await api.deleteUser() as Err<void, AuthPublicDeleteUserFailure>;

    expect(result.error, isA<AuthPublicRequiresRecentLogin>());
  });

  test('returns other exceptions as an unknown Err with the cause and stack trace', () async {
    final cause = Exception('network');
    when(() => repository.deleteUser()).thenThrow(cause);

    final result = await api.deleteUser() as Err<void, AuthPublicDeleteUserFailure>;

    expect(result.error, isA<AuthPublicUnknownFailure>().having((f) => f.cause, 'cause', same(cause)));
    expect(result.stackTrace, isNotNull);
  });

  test('rethrows Errors because they are bugs', () {
    when(() => repository.deleteUser()).thenThrow(StateError('bug'));

    expect(api.deleteUser, throwsStateError);
  });
}
