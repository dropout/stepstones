import 'package:auth/auth.dart';
import 'package:auth/src/data/datasource/auth/exception.dart';
import 'package:auth/src/data/service/default_auth_public_api.dart';
import 'package:auth/src/domain/entity/user_entity.dart';
import 'package:auth/src/domain/entity/user_meta_data_entity.dart';
import 'package:auth/src/domain/enum/signin_auth_provider_type.dart';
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
  late _MockSigninUseCase signinUseCase;
  late DefaultAuthPublicApi api;

  setUpAll(() => registerFallbackValue(SigninAuthProviderType.google));

  setUp(() {
    signinUseCase = _MockSigninUseCase();
    api = DefaultAuthPublicApi(
      authRepository: _MockAuthRepository(),
      signInWithAuthProviderUseCase: signinUseCase,
      signInWithEmailAndPasswordUseCase: _MockEmailSigninUseCase(),
      signOutUseCase: _MockSignoutUseCase(),
    );
  });

  final providers = <SigninAuthProviderType, Future<Result<AuthSignin, AuthPublicSignInFailure>> Function()>{
    SigninAuthProviderType.google: () => api.signInWithGoogle(),
    SigninAuthProviderType.apple: () => api.signInWithApple(),
  };

  for (final MapEntry(key: provider, value: signIn) in providers.entries) {
    group('sign in with ${provider.name}', () {
      test('returns the signed-in user as Ok', () async {
        when(() => signinUseCase.execute(provider)).thenAnswer(
          (_) async => (user: const UserEntity(uid: 'uid', metaData: UserMetaDataEntity()), isFirstSignin: true),
        );

        expect(await signIn(), const Ok<AuthSignin, AuthPublicSignInFailure>((userId: 'uid', isFirstSignin: true)));
      });

      test('returns a cancelled prompt as Err', () async {
        when(() => signinUseCase.execute(any())).thenThrow(const SignInCancelled('cancelled'));

        final result = await signIn();

        expect(
          result,
          isA<Err<AuthSignin, AuthPublicSignInFailure>>().having(
            (e) => e.error,
            'error',
            isA<AuthPublicSignInCancelled>(),
          ),
        );
      });

      test('returns other exceptions as an unknown Err with the cause and stack trace', () async {
        final cause = Exception('network error');
        when(() => signinUseCase.execute(any())).thenThrow(cause);

        final result = await signIn() as Err<AuthSignin, AuthPublicSignInFailure>;

        expect(result.error, isA<AuthPublicUnknownFailure>().having((f) => f.cause, 'cause', same(cause)));
        expect(result.stackTrace, isNotNull);
      });

      test('rethrows Errors because they are bugs', () {
        when(() => signinUseCase.execute(any())).thenThrow(StateError('bug'));

        expect(signIn, throwsStateError);
      });
    });
  }
}
