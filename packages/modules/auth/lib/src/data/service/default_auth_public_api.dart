import 'dart:async';

import 'package:auth/src/data/mapper/auth_public_failure_mapper.dart';
import 'package:auth/src/domain/enum/signin_auth_provider_type.dart';
import 'package:auth/src/domain/repository/auth_repository.dart';
import 'package:auth/src/domain/usecase/sign_in_with_auth_provider_use_case.dart';
import 'package:auth/src/domain/usecase/sign_in_with_email_and_password_use_case.dart';
import 'package:auth/src/domain/usecase/sign_out_use_case.dart';
import 'package:auth/src/public/api/auth_public_api.dart';
import 'package:auth/src/public/types/auth_public_failure.dart';
import 'package:core/core.dart';

/// Default [AuthPublicApi]; errors leave the module only as [AuthPublicFailure],
/// [AuthPublicSignInFailure], [AuthPublicEmailSignInFailure], [AuthPublicSignUpFailure],
/// [AuthPublicReauthenticationFailure] or [AuthPublicDeleteUserFailure].
class DefaultAuthPublicApi implements AuthPublicApi {
  final AuthRepository authRepository;

  final SigninWithAuthProviderUseCase signInWithAuthProviderUseCase;
  final SignInWithEmailAndPasswordUseCase signInWithEmailAndPasswordUseCase;
  final SignoutUseCase signOutUseCase;

  const DefaultAuthPublicApi({
    required this.authRepository,
    required this.signInWithAuthProviderUseCase,
    required this.signInWithEmailAndPasswordUseCase,
    required this.signOutUseCase,
  });

  @override
  Stream<AuthSession> get authSessionStream {
    return authRepository.authStateChange
        .map<AuthSession>((user) {
          if (user == null) {
            return (isAuthenticated: false, userId: null);
          }
          return (isAuthenticated: true, userId: user.uid);
        })
        .transform(
          StreamTransformer.fromHandlers(
            handleError: (error, stackTrace, sink) =>
              sink.addError(error.toPublicFailure(), stackTrace),
          ),
        );
  }

  @override
  Future<Result<AuthSignin, AuthPublicSignInFailure>> signInWithApple() => _signInWith(.apple);

  @override
  Future<Result<AuthSignin, AuthPublicSignInFailure>> signInWithGoogle() => _signInWith(.google);

  @override
  Future<Result<void, AuthPublicReauthenticationFailure>> reauthenticateWithApple() => _reauthenticateWith(.apple);

  @override
  Future<Result<void, AuthPublicReauthenticationFailure>> reauthenticateWithGoogle() => _reauthenticateWith(.google);

  @override
  Future<Result<String, AuthPublicSignUpFailure>> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) => Result.guard(
    () async => (await authRepository.signupWithEmailAndPassword(email: email, password: password)).uid,
    mapError: (error) => error.toSignUpFailure(),
  );

  @override
  Future<Result<String, AuthPublicEmailSignInFailure>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) => Result.guard(
    () => signInWithEmailAndPasswordUseCase.execute(
      email: email, 
      password: password,
    ),
    mapError: (error) => error.toEmailSignInFailure(),
  );

  @override
  Future<void> signOut() => _guard(authRepository.signOut);

  @override
  Future<Result<void, AuthPublicDeleteUserFailure>> deleteUser() =>
      Result.guard(authRepository.deleteUser, mapError: (error) => 
        error.toDeleteUserFailure());

  Future<Result<AuthSignin, AuthPublicSignInFailure>> _signInWith(SigninAuthProviderType provider) =>
      Result.guard(() async {
        final result = await signInWithAuthProviderUseCase.execute(provider);
        return (userId: result.user.uid, isFirstSignin: result.isFirstSignin);
      }, mapError: (error) => error.toSignInFailure());

  Future<Result<void, AuthPublicReauthenticationFailure>> _reauthenticateWith(SigninAuthProviderType provider) =>
      Result.guard(
        () => authRepository.reauthenticateWithAuthProvider(provider),
        mapError: (error) => error.toReauthenticationFailure(),
      );

  /// Keeps the original stack trace so crash reports point at the real failure site.
  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(error.toPublicFailure(), stackTrace);
    }
  }
}
