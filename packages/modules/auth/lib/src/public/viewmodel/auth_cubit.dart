import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:core/core.dart';
import 'package:auth/src/public/types/auth_public_failure.dart';
import 'package:auth/src/public/api/auth_public_api.dart';

enum _SignInProvider { google, apple }

class AuthCubit extends Cubit<AuthState>
    with LoggerMixin
    implements AuthStateCubit {
  final ProfileNavigator profileNavigator;
  final HomeNavigator homeNavigator;
  final AuthPublicApi authApi;
  final AnalyticsService analyticsService;
  final CrashlyticsService crashlyticsService;

  late StreamSubscription<String?> _userIdStreamSub;

  /// Tracks the version of the current authentication operation.
  // Incremented each time a new authentication operation starts.
  // This helps prevent race conditions where an older authentication 
  // operation completes after a newer one has started.
  // (Like for example, signing out and then signing back in quickly,
  // before the signout operation finishes - that would override the newer sign-in state).
  int _authOperationVersion = 0;

  AuthCubit({
    required this.profileNavigator,
    required this.homeNavigator,
    required this.authApi,
    required this.analyticsService,
    required this.crashlyticsService,
    AuthState initialAuthState = const AuthState.initial(),
  }) : super(initialAuthState) {
    _userIdStreamSub = authApi.authSessionStream
        .map((s) => s.userId)
        .listen(
          _handleUserIdChange,
          onError: (error, stackTrace) {
            crashlyticsService.recordError(
              exception: error,
              stackTrace: stackTrace,
              reason: 'Error occured when receiving event from _userId_ stream',
            );
          },
        );
  }

  Future<void> initializeAuth() async {
    if (isClosed) {
      return;
    }

    String? userId = (await authApi.authSessionStream.first).userId;
    if (userId != null) {
      emit(AuthState.signedIn(userId: userId));
    } else {
      emit(const AuthState.signedOut());
    }
  }

  @override
  Future<void> signinWithGoogle({
    void Function(String userId, bool isFirstSignin)? onComplete,
  }) => _signInWithProvider(.google, onComplete: onComplete);

  @override
  Future<void> signinWithApple({
    void Function(String userId, bool isFirstSignin)? onComplete,
  }) => _signInWithProvider(.apple, onComplete: onComplete);

  Future<void> _signInWithProvider(
    _SignInProvider provider, {
    void Function(String userId, bool isFirstSignin)? onComplete,
  }) async {
    final operationVersion = ++_authOperationVersion;
    logger.t('Signing in with ${provider.name}');
    emit(const AuthState.signingIn());
    Result<AuthSignin, AuthPublicSignInFailure> result;
    try {
      result = await switch (provider) {
        .google => authApi.signInWithGoogle(),
        .apple => authApi.signInWithApple(),
      };
    } catch (error, stackTrace) {
      // Bugs bypass Result, but sign-in must never leave the user stuck on the loading animation.
      result = Err(
        AuthPublicUnknownFailure(error.toString(), cause: error),
        stackTrace,
      );
    }
    switch (result) {
      case Ok(value: (:final userId, :final isFirstSignin)):
        if (operationVersion != _authOperationVersion) {
          return;
        }
        emit(AuthState.signedIn(userId: userId));
        onComplete?.call(userId, isFirstSignin);
        _logAnalyticsSuccessfulSignin();
        logger.t('Successfully signed in with ${provider.name}');
        _handleSuccessfulSigninRedirect(userId, isFirstSignin);
      case Err(error: AuthPublicSignInCancelled()):
        if (operationVersion != _authOperationVersion) {
          return;
        }
        logger.t('Sign in cancelled');
        emit(const AuthState.signedOut());
      case Err(
        error: final AuthPublicUnknownFailure failure,
        :final stackTrace,
      ):
        crashlyticsService.recordError(
          exception: failure.cause ?? failure,
          stackTrace: stackTrace,
          reason: 'Unable to sign in with ${provider.name}',
        );
        if (operationVersion != _authOperationVersion) {
          return;
        }
        emit(const AuthState.error());
    }
  }

  @override
  Future<void> signinWithEmailAndPassword({
    required String email,
    required String password,
    void Function(String userId)? onComplete,
    void Function(Object? error, StackTrace stackTrace)? onError,
  }) async {
    final operationVersion = ++_authOperationVersion;
    logger.t('Signing in with Email and Password...');
    emit(const AuthState.signingIn());
    Result<String, AuthPublicEmailSignInFailure> result;
    try {
      result = await authApi.signInWithEmailAndPassword(email: email, password: password);
    } catch (error, stackTrace) {
      // Bugs bypass Result, but sign-in must never leave the user stuck on the loading animation.
      result = Err(AuthPublicUnknownFailure(error.toString(), cause: error), stackTrace);
    }
    switch (result) {
      case Ok(value: final userId):
        if (operationVersion != _authOperationVersion) {
          return;
        }
        emit(AuthState.signedIn(userId: userId));
        onComplete?.call(userId);
        _logAnalyticsSuccessfulSignin();
        logger.t('Successfully signed in with Email and Password');

        // Email/password sign-in is currently only used for integration tests,
        // so we don't need to handle first-time sign-in redirects here.
        profileNavigator.navigateToProfile(userId, type: .replace);
      case Err(error: final AuthPublicInvalidCredentials failure, :final stackTrace):
        if (operationVersion != _authOperationVersion) {
          return;
        }
        logger.t('Sign in rejected: invalid credentials');
        emit(const AuthState.error());
        onError?.call(failure, stackTrace ?? StackTrace.current);
      case Err(error: final AuthPublicUnknownFailure failure, :final stackTrace):
        final trace = stackTrace ?? StackTrace.current;
        crashlyticsService.recordError(
          exception: failure.cause ?? failure,
          stackTrace: trace,
          reason: 'Unable to sign in with Email and Password',
        );
        if (operationVersion != _authOperationVersion) {
          return;
        }
        emit(const AuthState.error());
        onError?.call(failure.cause ?? failure, trace);
    }
  }

  @override
  Future<void> signupWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final operationVersion = ++_authOperationVersion;
    logger.t('Signing up with Email and Password...');
    emit(const AuthState.signingIn());
    Result<String, AuthPublicSignUpFailure> result;
    try {
      result = await authApi.signUpWithEmailAndPassword(email: email, password: password);
    } catch (error, stackTrace) {
      // Bugs bypass Result, but sign-up must never leave the user stuck on the loading animation.
      result = Err(AuthPublicUnknownFailure(error.toString(), cause: error), stackTrace);
    }
    switch (result) {
      case Ok(value: final userId):
        if (operationVersion != _authOperationVersion) {
          return;
        }
        emit(AuthState.signedIn(userId: userId));
        logger.t('Successfully signed up with Email and Password');
      case Err(error: AuthPublicEmailAlreadyInUse() || AuthPublicWeakPassword() || AuthPublicInvalidEmail()):
        if (operationVersion != _authOperationVersion) {
          return;
        }
        logger.t('Sign up rejected: ${result.error.message}');
        emit(const AuthState.error());
      case Err(error: final AuthPublicUnknownFailure failure, :final stackTrace):
        crashlyticsService.recordError(
          exception: failure.cause ?? failure,
          stackTrace: stackTrace,
          reason: 'Unable to sign up with Email and Password',
        );
        if (operationVersion != _authOperationVersion) {
          return;
        }
        emit(const AuthState.error());
    }
  }

  @override
  Future<void> signOut({Function()? onSignedOut}) async {
    final operationVersion = ++_authOperationVersion;
    logger.t('Signing out...');
    Result<void, AuthPublicSignOutFailure> result;
    try {
      result = await authApi.signOut();
    } catch (error, stackTrace) {
      // Bugs bypass Result, but they must still be reported.
      result = Err(AuthPublicUnknownFailure(error.toString(), cause: error), stackTrace);
    }
    switch (result) {
      case Ok():
        if (operationVersion != _authOperationVersion) {
          return;
        }
        onSignedOut?.call();
        emit(const AuthState.signedOut());
        logger.t('Successfully signed out');
        _logAnalyticsSuccessfulSignout();
      case Err(error: final AuthPublicUnknownFailure failure, :final stackTrace):
        crashlyticsService.recordError(
          exception: failure.cause ?? failure,
          stackTrace: stackTrace,
          reason: 'Unable to sign out!',
        );
    }
  }

  @override
  void dismissSigninError() {
    emit(const AuthState.signedOut());
  }

  void _handleUserIdChange(String? userId) {
    if (isClosed) {
      return;
    }
    if (userId != null) {
      logger.t('User ID change received, user signed in...');
      emit(AuthState.signedIn(userId: userId));
    } else {
      logger.t('User ID change received, user signed out...');
      emit(const AuthState.signedOut());
    }
  }

  @override
  Future<void> close() async {
    await _userIdStreamSub.cancel();
    return super.close();
  }

  void _handleSuccessfulSigninRedirect(String userId, bool isFirstSignin) {
    if (isFirstSignin) {
      profileNavigator.navigateToOnboarding(
        userId,
        intent: .firstSignIn,
        type: .replace,
      );
    } else {
      homeNavigator.navigateToHome(type: .go, gradientTransition: true);
    }
  }

  void _logAnalyticsSuccessfulSignin() {
    analyticsService.logEvent(name: 'sign_in');
  }

  void _logAnalyticsSuccessfulSignout() {
    analyticsService.logEvent(name: 'sign_out');
  }
}
