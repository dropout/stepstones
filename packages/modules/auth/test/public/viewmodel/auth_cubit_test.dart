import 'dart:async';

import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthPublicApi extends Mock implements AuthPublicApi;

class _MockProfileNavigator extends Mock implements ProfileNavigator;

class _MockHomeNavigator extends Mock implements HomeNavigator;

void main() {
  late _MockAuthPublicApi authApi;
  late _MockProfileNavigator profileNavigator;
  late _MockHomeNavigator homeNavigator;
  late MockCrashlyticsService crashlytics;
  late AuthCubit cubit;

  setUp(() {
    authApi = _MockAuthPublicApi();
    crashlytics = MockCrashlyticsService();
    profileNavigator = _MockProfileNavigator();
    homeNavigator = _MockHomeNavigator();
    when(() => authApi.authSessionStream).thenAnswer((_) => const Stream.empty());
    cubit = AuthCubit(
      profileNavigator: profileNavigator,
      homeNavigator: homeNavigator,
      authApi: authApi,
      analyticsService: MockAnalyticsService(),
      crashlyticsService: crashlytics,
    );
  });

  tearDown(() => cubit.close());

  final providers =
      <
        String,
        ({
          Future<Result<AuthSignin, AuthPublicSignInFailure>> Function() Function(_MockAuthPublicApi) apiCall,
          Future<void> Function(AuthCubit) signIn,
        })
      >{
        'Google': (
          apiCall: (api) => api.signInWithGoogle,
          signIn: (cubit) => cubit.signinWithGoogle(),
        ),
        'Apple': (
          apiCall: (api) => api.signInWithApple,
          signIn: (cubit) => cubit.signinWithApple(),
        ),
      };

  for (final MapEntry(key: provider, value: (:apiCall, :signIn)) in providers.entries) {
    group('$provider sign-in', () {
      test('returns to signed out without reporting an error when cancelled', () async {
        when(() => apiCall(authApi)()).thenAnswer(
          (_) async => const Err(AuthPublicSignInCancelled('cancelled')),
        );

        await signIn(cubit);

        expect(cubit.state, const AuthState.signedOut());
        verifyNever(
          () => crashlytics.recordError(
            exception: any(named: 'exception'),
            stackTrace: any(named: 'stackTrace'),
            reason: any(named: 'reason'),
          ),
        );
      });

      test('reports other failures with their stack trace and emits an error state', () async {
        final cause = Exception('network');
        final trace = StackTrace.current;
        when(() => apiCall(authApi)())
            .thenAnswer((_) async => Err(AuthPublicUnknownFailure('network', cause: cause), trace));

        await signIn(cubit);

        expect(cubit.state, const AuthState.error());
        verify(
          () => crashlytics.recordError(
            exception: cause,
            stackTrace: trace,
            reason: any(named: 'reason'),
          ),
        ).called(1);
      });

      test('reports a thrown bug and emits an error state', () async {
        final bug = StateError('bug');
        when(() => apiCall(authApi)()).thenThrow(bug);

        await signIn(cubit);

        expect(cubit.state, const AuthState.error());
        verify(
          () => crashlytics.recordError(
            exception: bug,
            stackTrace: any(named: 'stackTrace'),
            reason: any(named: 'reason'),
          ),
        ).called(1);
      });

      test('emits signed in and opens home with the gradient wipe on success', () async {
        when(() => apiCall(authApi)()).thenAnswer(
          (_) async => const Ok((userId: 'uid', isFirstSignin: false)),
        );
        when(() => homeNavigator.navigateToHome(type: .go, gradientTransition: true)).thenAnswer((_) async {});

        await signIn(cubit);

        expect(cubit.state, const AuthState.signedIn(userId: 'uid'));
        verify(() => homeNavigator.navigateToHome(type: .go, gradientTransition: true)).called(1);
      });

      test('opens onboarding on first sign-in', () async {
        when(() => apiCall(authApi)()).thenAnswer(
          (_) async => const Ok((userId: 'uid', isFirstSignin: true)),
        );
        when(() => profileNavigator.navigateToOnboarding('uid', intent: .firstSignIn, type: .replace))
            .thenAnswer((_) async {});

        await signIn(cubit);

        verify(() => profileNavigator.navigateToOnboarding('uid', intent: .firstSignIn, type: .replace)).called(1);
      });
    });
  }

  group('email and password sign-in', () {
    void stub(Result<String, AuthPublicEmailSignInFailure> result) => when(
      () => authApi.signInWithEmailAndPassword(email: 'user@example.com', password: 'secret'),
    ).thenAnswer((_) async => result);

    Future<void> signIn() => cubit.signinWithEmailAndPassword(email: 'user@example.com', password: 'secret');

    test('emits signed in and opens the profile on success', () async {
      stub(const Ok('uid'));
      when(() => profileNavigator.navigateToProfile('uid', type: .replace)).thenAnswer((_) async {});

      await signIn();

      expect(cubit.state, const AuthState.signedIn(userId: 'uid'));
      verify(() => profileNavigator.navigateToProfile('uid', type: .replace)).called(1);
    });

    test('emits an error state without reporting invalid credentials', () async {
      stub(const Err(AuthPublicInvalidCredentials('invalid-credential')));

      await signIn();

      expect(cubit.state, const AuthState.error());
      verifyNever(
        () => crashlytics.recordError(
          exception: any(named: 'exception'),
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      );
    });

    test('reports other failures with their stack trace and emits an error state', () async {
      final cause = Exception('network');
      final trace = StackTrace.current;
      stub(Err(AuthPublicUnknownFailure('network', cause: cause), trace));

      await signIn();

      expect(cubit.state, const AuthState.error());
      verify(
        () => crashlytics.recordError(
          exception: cause,
          stackTrace: trace,
          reason: any(named: 'reason'),
        ),
      ).called(1);
    });

    test('reports a thrown bug and emits an error state', () async {
      final bug = StateError('bug');
      when(
        () => authApi.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(bug);

      await signIn();

      expect(cubit.state, const AuthState.error());
      verify(
        () => crashlytics.recordError(
          exception: bug,
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ).called(1);
    });
  });

  group('email and password sign-up', () {
    void stub(Result<String, AuthPublicSignUpFailure> result) => when(
      () => authApi.signUpWithEmailAndPassword(email: 'user@example.com', password: 'secret'),
    ).thenAnswer((_) async => result);

    Future<void> signUp() => cubit.signupWithEmailAndPassword(email: 'user@example.com', password: 'secret');

    test('emits signed in on success', () async {
      stub(const Ok('uid'));

      await signUp();

      expect(cubit.state, const AuthState.signedIn(userId: 'uid'));
    });

    for (final failure in const <AuthPublicSignUpFailure>[
      AuthPublicEmailAlreadyInUse('taken'),
      AuthPublicWeakPassword('weak'),
      AuthPublicInvalidEmail('invalid'),
    ]) {
      test('emits an error state without reporting ${failure.runtimeType}', () async {
        stub(Err(failure));

        await signUp();

        expect(cubit.state, const AuthState.error());
        verifyNever(
          () => crashlytics.recordError(
            exception: any(named: 'exception'),
            stackTrace: any(named: 'stackTrace'),
            reason: any(named: 'reason'),
          ),
        );
      });
    }

    test('reports other failures with their stack trace and emits an error state', () async {
      final cause = Exception('network');
      final trace = StackTrace.current;
      stub(Err(AuthPublicUnknownFailure('network', cause: cause), trace));

      await signUp();

      expect(cubit.state, const AuthState.error());
      verify(
        () => crashlytics.recordError(
          exception: cause,
          stackTrace: trace,
          reason: any(named: 'reason'),
        ),
      ).called(1);
    });

    test('reports a thrown bug and emits an error state', () async {
      final bug = StateError('bug');
      when(
        () => authApi.signUpWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(bug);

      await signUp();

      expect(cubit.state, const AuthState.error());
      verify(
        () => crashlytics.recordError(
          exception: bug,
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ).called(1);
    });
  });

  group('sign-out', () {
    test('emits signed out and notifies the caller on success', () async {
      when(() => authApi.signOut()).thenAnswer((_) async => const Ok(null));
      var notified = false;

      await cubit.signOut(onSignedOut: () => notified = true);

      expect(cubit.state, const AuthState.signedOut());
      expect(notified, isTrue);
    });

    test('continues observing session changes after sign-out', () async {
      final sessions = StreamController<AuthSession>();
      await cubit.close();
      when(() => authApi.authSessionStream).thenAnswer((_) => sessions.stream);
      cubit = AuthCubit(
        profileNavigator: profileNavigator,
        homeNavigator: homeNavigator,
        authApi: authApi,
        analyticsService: MockAnalyticsService(),
        crashlyticsService: crashlytics,
      );
      when(() => authApi.signOut()).thenAnswer((_) async => const Ok(null));

      await cubit.signOut();
      sessions.add(const (isAuthenticated: true, userId: 'uid'));
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, const AuthState.signedIn(userId: 'uid'));
      await sessions.close();
    });

    test('does not overwrite a newer sign-in when sign-out finishes late', () async {
      final signOut = Completer<Result<void, AuthPublicSignOutFailure>>();
      when(() => authApi.signOut()).thenAnswer((_) => signOut.future);
      when(() => authApi.signInWithGoogle()).thenAnswer(
        (_) async => const Ok((userId: 'uid', isFirstSignin: false)),
      );
      when(() => homeNavigator.navigateToHome(type: .go, gradientTransition: true)).thenAnswer((_) async {});

      final signOutFuture = cubit.signOut();
      await cubit.signinWithGoogle();
      signOut.complete(const Ok(null));
      await signOutFuture;

      expect(cubit.state, const AuthState.signedIn(userId: 'uid'));
    });

    test('reports a failure with its stack trace and keeps the current state', () async {
      final cause = Exception('network');
      final trace = StackTrace.current;
      when(
        () => authApi.signOut(),
      ).thenAnswer((_) async => Err(AuthPublicUnknownFailure('network', cause: cause), trace));
      final before = cubit.state;

      await cubit.signOut();

      expect(cubit.state, before);
      verify(
        () => crashlytics.recordError(
          exception: cause,
          stackTrace: trace,
          reason: any(named: 'reason'),
        ),
      ).called(1);
    });

    test('reports a thrown bug', () async {
      final bug = StateError('bug');
      when(() => authApi.signOut()).thenThrow(bug);

      await cubit.signOut();

      verify(
        () => crashlytics.recordError(
          exception: bug,
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ).called(1);
    });
  });
}
