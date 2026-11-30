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
  late _MockEmailSigninUseCase emailSigninUseCase;
  late _MockAuthRepository authRepository;
  late DefaultAuthPublicApi api;

  setUpAll(() => registerFallbackValue(SigninAuthProviderType.google));

  setUp(() {
    signinUseCase = _MockSigninUseCase();
    emailSigninUseCase = _MockEmailSigninUseCase();
    authRepository = _MockAuthRepository();
    api = DefaultAuthPublicApi(
      authRepository: authRepository,
      signInWithAuthProviderUseCase: signinUseCase,
      signInWithEmailAndPasswordUseCase: emailSigninUseCase,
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

  group('sign in with email and password', () {
    Future<Result<String, AuthPublicEmailSignInFailure>> signIn() =>
        api.signInWithEmailAndPassword(email: 'user@example.com', password: 'secret');

    void stubThrow(Object error) => when(
      () => emailSigninUseCase.execute(email: any(named: 'email'), password: any(named: 'password')),
    ).thenThrow(error);

    test('returns the user id as Ok', () async {
      when(() => emailSigninUseCase.execute(email: 'user@example.com', password: 'secret'))
          .thenAnswer((_) async => 'uid');

      expect(await signIn(), const Ok<String, AuthPublicEmailSignInFailure>('uid'));
    });

    test('returns invalid credentials as Err', () async {
      stubThrow(const InvalidCredentials('invalid-credential'));

      final result = await signIn() as Err<String, AuthPublicEmailSignInFailure>;

      expect(result.error, isA<AuthPublicInvalidCredentials>());
    });

    test('returns other exceptions as an unknown Err with the cause and stack trace', () async {
      final cause = Exception('network error');
      stubThrow(cause);

      final result = await signIn() as Err<String, AuthPublicEmailSignInFailure>;

      expect(result.error, isA<AuthPublicUnknownFailure>().having((f) => f.cause, 'cause', same(cause)));
      expect(result.stackTrace, isNotNull);
    });

    test('rethrows Errors because they are bugs', () {
      stubThrow(StateError('bug'));

      expect(signIn, throwsStateError);
    });
  });

  group('sign up with email and password', () {
    Future<Result<String, AuthPublicSignUpFailure>> signUp() =>
        api.signUpWithEmailAndPassword(email: 'user@example.com', password: 'secret');

    void stubThrow(Object error) => when(
      () => authRepository.signupWithEmailAndPassword(email: any(named: 'email'), password: any(named: 'password')),
    ).thenThrow(error);

    test('returns the new user id as Ok', () async {
      when(() => authRepository.signupWithEmailAndPassword(email: 'user@example.com', password: 'secret'))
          .thenAnswer((_) async => const UserEntity(uid: 'uid', metaData: UserMetaDataEntity()));

      expect(await signUp(), const Ok<String, AuthPublicSignUpFailure>('uid'));
    });

    final expected = <Exception, TypeMatcher<AuthPublicSignUpFailure>>{
      const EmailAlreadyInUse('taken'): isA<AuthPublicEmailAlreadyInUse>(),
      const WeakPassword('weak'): isA<AuthPublicWeakPassword>(),
      const InvalidEmail('invalid'): isA<AuthPublicInvalidEmail>(),
    };
    for (final MapEntry(key: exception, value: matcher) in expected.entries) {
      test('returns ${exception.runtimeType} as Err', () async {
        stubThrow(exception);

        final result = await signUp() as Err<String, AuthPublicSignUpFailure>;

        expect(result.error, matcher);
      });
    }

    test('returns other exceptions as an unknown Err with the cause and stack trace', () async {
      final cause = Exception('network error');
      stubThrow(cause);

      final result = await signUp() as Err<String, AuthPublicSignUpFailure>;

      expect(result.error, isA<AuthPublicUnknownFailure>().having((f) => f.cause, 'cause', same(cause)));
      expect(result.stackTrace, isNotNull);
    });

    test('rethrows Errors because they are bugs', () {
      stubThrow(StateError('bug'));

      expect(signUp, throwsStateError);
    });
  });

  group('sign out', () {
    test('returns Ok when the session ends', () async {
      when(() => authRepository.signOut()).thenAnswer((_) async {});

      expect(await api.signOut(), const Ok<void, AuthPublicSignOutFailure>(null));
    });

    test('returns exceptions as an unknown Err with the cause and stack trace', () async {
      final cause = Exception('network error');
      when(() => authRepository.signOut()).thenThrow(cause);

      final result = await api.signOut() as Err<void, AuthPublicSignOutFailure>;

      expect(result.error, isA<AuthPublicUnknownFailure>().having((f) => f.cause, 'cause', same(cause)));
      expect(result.stackTrace, isNotNull);
    });

    test('rethrows Errors because they are bugs', () {
      when(() => authRepository.signOut()).thenThrow(StateError('bug'));

      expect(api.signOut, throwsStateError);
    });
  });
}
