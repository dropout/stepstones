import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthPublicApi extends Mock implements AuthPublicApi;

class _MockProfileNavigator extends Mock implements ProfileNavigator;

void main() {
  late _MockAuthPublicApi authApi;  
  late _MockProfileNavigator profileNavigator;
  late MockCrashlyticsService crashlytics;
  late AuthCubit cubit;

  setUp(() {
    authApi = _MockAuthPublicApi();
    crashlytics = MockCrashlyticsService();
    profileNavigator = _MockProfileNavigator();
    when(() => authApi.authSessionStream)
        .thenAnswer((_) => const Stream.empty());
    cubit = AuthCubit(
      profileNavigator: profileNavigator,
      authApi: authApi,
      analyticsService: MockAnalyticsService(),
      crashlyticsService: crashlytics,
    );
  });

  tearDown(() => cubit.close());

  group('cancelled sign-in', () {
    final cases = <String, Future<void> Function()>{
      'Google': () => cubit.signinWithGoogle(),
      'Apple': () => cubit.signinWithApple(),
    };

    for (final MapEntry(key: provider, value: signIn) in cases.entries) {
      test(
        '$provider returns to signed out without reporting an error',
        () async {
          when(() => authApi.signInWithGoogle()).thenAnswer(
            (_) async => const Err(AuthPublicSignInCancelled('cancelled')),
          );
          when(() => authApi.signInWithApple())
              .thenThrow(const AuthPublicSignInCancelled('cancelled'));

          await signIn();

          expect(cubit.state, const AuthState.signedOut());
          verifyNever(
            () => crashlytics.recordError(
              exception: any(named: 'exception'),
              stackTrace: any(named: 'stackTrace'),
              reason: any(named: 'reason'),
            ),
          );
        },
      );
    }
  });

  test('other sign-in failures report the cause with its stack trace and emit an error state', () async {
    final cause = Exception('network');
    final trace = StackTrace.current;
    when(() => authApi.signInWithGoogle()).thenAnswer(
      (_) async =>
        Err(AuthPublicUnknownFailure('network', cause: cause), trace));

    await cubit.signinWithGoogle();

    expect(cubit.state, const AuthState.error());
    verify(
      () => crashlytics.recordError(
        exception: cause,
        stackTrace: trace,
        reason: any(named: 'reason'),
      ),
    ).called(1);
  });

  test('a bug thrown during Google sign-in is reported and emits an error state', () async {
    final bug = StateError('bug');
    when(() => authApi.signInWithGoogle()).thenThrow(bug);

    await cubit.signinWithGoogle();

    expect(cubit.state, const AuthState.error());
    verify(
      () => crashlytics.recordError(
        exception: bug,
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ).called(1);
  });

  test(
    'a successful Google sign-in emits signed in and opens the profile',
    () async {
      when(() => authApi.signInWithGoogle()).thenAnswer(
        (_) async => const Ok((userId: 'uid', isFirstSignin: false)),
      );
      when(() => profileNavigator.navigateToProfile('uid', type: .replace))
        .thenAnswer((_) async {});

      await cubit.signinWithGoogle();

      expect(cubit.state, const AuthState.signedIn(userId: 'uid'));
      verify(() => profileNavigator.navigateToProfile('uid', type: .replace))
        .called(1);
    },
  );
}
