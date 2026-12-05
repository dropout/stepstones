import 'package:auth/src/presentation/view/login_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import 'package:core/core.dart';

import '../../auth_test_helper.dart';

void main() {
  group('LoginScreen', () {
    late MockAuthStateCubit mockAuthCubit;
    late MockUrlLauncher mockUrlLauncher;
    late MockServices mockServices;
    late MockAnalyticsService mockAnalyticsService;
    late MockHapticsService mockHapticsService;
    late MockRemoteSettingsService mockRemoteSettingsService;
    final remoteSettings = RemoteSettings(
      termsOfServiceUrl: 'https://example.test/terms',
      privacyPolicyUrl: 'https://example.test/privacy',
    );

    setUp(() {
      mockAuthCubit = MockAuthStateCubit();
      mockUrlLauncher = MockUrlLauncher();
      mockServices = MockServices();
      mockAnalyticsService = MockAnalyticsService();
      mockHapticsService = MockHapticsService();
      mockRemoteSettingsService = MockRemoteSettingsService();

      when(() => mockServices.analyticsService).thenReturn(mockAnalyticsService);
      when(() => mockServices.hapticsService).thenReturn(mockHapticsService);
      when(() => mockServices.urlLauncher).thenReturn(mockUrlLauncher);
    });

    group('LoginScreen states', () {
      testWidgets('LoginScreen can display login buttons when signed out', (WidgetTester tester) async {
        when(() => mockAuthCubit.state).thenReturn(const AuthState.signedOut());

        await tester.pumpWidget(
          AuthTestHelper.withLocalizationProvider(
            BlocProvider<AuthStateCubit>(
              create: (context) => mockAuthCubit,
              child: ShaderRenderingScope(enabled: false, child: const LoginScreen()),
            ),
          ),
        );

        // Pump the widget multiple times to allow animations and async operations to complete
        for (var i = 0; i < 30; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(find.text('Bejelentkezés Google-lal'), findsOneWidget);
        expect(find.text('Bejelentkezés Apple-lel'), findsOneWidget);
        expect(find.text('Bejelentkezés után:'), findsOneWidget);
        expect(find.text('- Használhatod az énekkönyvtárat'), findsOneWidget);
        expect(find.text('- Követheted a gyakorlásod alakulását'), findsOneWidget);
        expect(find.text('- Támogatást találhatsz a közös gyakorlásban'), findsOneWidget);

        expect(find.textContaining('Felhasználási feltételeket', findRichText: true), findsOneWidget);
        expect(find.textContaining('Adatvédelmi nyilatkozatot', findRichText: true), findsOneWidget);
      });

      testWidgets('LoginScreen can display a loading indicator', (WidgetTester tester) async {
        when(() => mockAuthCubit.state).thenReturn(const AuthState.signingIn());

        await tester.pumpWidget(
          AuthTestHelper.withLocalizationProvider(
            BlocProvider<AuthStateCubit>(
              create: (context) => mockAuthCubit,
              child: ShaderRenderingScope(enabled: false, child: const LoginScreen()),
            ),
          ),
        );

        await tester.pump();
        expect(find.byType(AppLoadingDisplay), findsOneWidget);
      });

      testWidgets('LoginScreen can display an error message', (WidgetTester tester) async {
        when(() => mockAuthCubit.state).thenReturn(const AuthState.error());

        await tester.pumpWidget(
          AuthTestHelper.withLocalizationProvider(
            BlocProvider<AuthStateCubit>(
              create: (context) => mockAuthCubit,
              child: ShaderRenderingScope(enabled: false, child: const LoginScreen()),
            ),
          ),
        );

        await tester.pumpAndSettle();
        expect(find.byType(AppErrorDisplay), findsOneWidget);
      });
    });

    group('LoginScreen events', () {
      testWidgets('LoginScreen has working login with Google button', (WidgetTester tester) async {
        when(() => mockAuthCubit.state).thenReturn(const AuthState.signedOut());

        when(() => mockUrlLauncher.launchInAppWebView(any())).thenAnswer((_) => Future.value(true));

        when(() => mockAuthCubit.signinWithGoogle(onComplete: any(named: 'onComplete')))
            .thenAnswer((_) => Future.value(null));

        await tester.pumpWidget(
          Provider<Services>(
            create: (context) => mockServices,
            child: AuthTestHelper.withLocalizationProvider(
              BlocProvider<AuthStateCubit>(
                create: (context) => mockAuthCubit,
                child: ShaderRenderingScope(enabled: false, child: LoginScreen()),
              ),
            ),
          ),
        );

        // Pump the widget multiple times to allow animations and async operations to complete
        for (var i = 0; i < 30; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        final googleButton = find.widgetWithText(AppButton, 'Bejelentkezés Google-lal');
        expect(googleButton, findsOneWidget);

        await tester.tap(googleButton);

        verify(() => mockAuthCubit.signinWithGoogle(onComplete: any(named: 'onComplete'))).called(1);
      });

      testWidgets('LoginScreen has working login with Apple button', (WidgetTester tester) async {
        when(() => mockAuthCubit.state).thenReturn(const AuthState.signedOut());

        when(() => mockUrlLauncher.launchInAppWebView(any())).thenAnswer((_) => Future.value(true));

        when(() => mockAuthCubit.signinWithApple(onComplete: any(named: 'onComplete')))
            .thenAnswer((_) => Future.value(null));

        await tester.pumpWidget(
          Provider<Services>(
            create: (context) => mockServices,
            child: AuthTestHelper.withLocalizationProvider(
              BlocProvider<AuthStateCubit>(
                create: (context) => mockAuthCubit,
                child: ShaderRenderingScope(enabled: false, child: LoginScreen()),
              ),
            ),
          ),
        );

        // Pump the widget multiple times to allow animations and async operations to complete
        for (var i = 0; i < 30; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        final appleButton = find.widgetWithText(AppButton, 'Bejelentkezés Apple-lel');
        expect(appleButton, findsOneWidget);
        await tester.tap(appleButton);
        verify(() => mockAuthCubit.signinWithApple(onComplete: any(named: 'onComplete'))).called(1);
      });

      Future<void> pumpSignedOutWithRemoteSettings(WidgetTester tester) async {
        when(() => mockAuthCubit.state).thenReturn(const AuthState.signedOut());
        when(() => mockUrlLauncher.launchInAppWebView(any())).thenAnswer((_) => Future.value(true));
        when(() => mockRemoteSettingsService.onRemoteSettingsChanged).thenAnswer((_) => const Stream.empty());

        await tester.pumpWidget(
          Provider<Services>(
            create: (context) => mockServices,
            child: AuthTestHelper.withLocalizationProvider(
              MultiBlocProvider(
                providers: [
                  BlocProvider<AuthStateCubit>(create: (context) => mockAuthCubit),
                  BlocProvider<RemoteSettingsCubit>(
                    create: (context) => RemoteSettingsCubit(
                      initialRemoteSettings: remoteSettings,
                      remoteSettingsService: mockRemoteSettingsService,
                      crashlyticsService: MockCrashlyticsService(),
                    ),
                  ),
                ],
                child: ShaderRenderingScope(enabled: false, child: LoginScreen()),
              ),
            ),
          ),
        );

        // Pump the widget multiple times to allow animations and async operations to complete
        for (var i = 0; i < 30; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      Future<void> tapLegalLink(WidgetTester tester, String label) async {
        final link = find.textContaining(label, findRichText: true);
        expect(link, findsOneWidget);
        await tester.ensureVisible(link);
        await tester.pump(const Duration(milliseconds: 100));
        await tester.tapOnText(find.textRange.ofSubstring(label));
      }

      testWidgets('LoginScreen opens the remote terms of service URL', (WidgetTester tester) async {
        await pumpSignedOutWithRemoteSettings(tester);
        await tapLegalLink(tester, 'Felhasználási feltételeket');
        verify(() => mockUrlLauncher.launchInAppWebView(remoteSettings.termsOfServiceUrl)).called(1);
      });

      testWidgets('LoginScreen opens the remote privacy policy URL', (WidgetTester tester) async {
        await pumpSignedOutWithRemoteSettings(tester);
        await tapLegalLink(tester, 'Adatvédelmi nyilatkozatot');
        verify(() => mockUrlLauncher.launchInAppWebView(remoteSettings.privacyPolicyUrl)).called(1);
      });
    });
  });
}
