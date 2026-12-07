import 'dart:async';

import 'package:faker/faker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/profile.dart';
import 'package:provider/provider.dart';

import 'package:core/core.dart';
import 'package:session/src/data/datasource/faker_session_extension.dart';
import 'package:session/src/data/mapper/session_mapper.dart';
import 'package:session/src/domain/entity/session_entity.dart';
import 'package:session/src/presentation/view/session_completed_screen.dart';
import 'package:session/src/presentation/viewmodel/session_completed/session_completed_cubit.dart';
import 'package:session/src/public/view/session_result.dart';
import 'package:session/src/public/view/signed_in_completed_view.dart';
import 'package:session/src/public/view/signed_out_completed_view.dart';

import '../../session_mock_definitions.dart';
import '../../session_test_helper.dart';

void main() {
  late MockProfileCubit profileCubit;
  late MockAuthStateCubit mockAuthBloc;
  late MockSessionCompletedCubit sessionCompletedCubit;
  late MockServices mockServices;
  late MockHomeNavigator mockHomeNavigator;
  late MockHapticsService mockHapticsService;
  late MockResourceResolver mockResourceResolver;

  const quietSettings = ProfileSettings(
    statsEnabled: false,
    usePresenceFeature: false,
  );

  Future<void> pumpScreen(WidgetTester tester, SessionEntity session) async {
    await tester.pumpWidget(
      SessionTestHelper.withLocalizationProvider(
        MultiProvider(
          providers: [
            BlocProvider<AuthStateCubit>.value(value: mockAuthBloc),
            BlocProvider<ProfileCubit>.value(value: profileCubit),
            Provider<Services>.value(value: mockServices),
          ],
          child: SessionCompletedScreen(session: session.toApi()),
        ),
      ),
    );
    await tester.pump();
  }

  void signIn(String profileId) {
    when(() => mockAuthBloc.state).thenReturn(AuthState.signedIn(userId: profileId));
  }

  setUp(() {
    profileCubit = MockProfileCubit();
    mockAuthBloc = MockAuthStateCubit();
    sessionCompletedCubit = MockSessionCompletedCubit();
    mockServices = MockServices();
    mockHomeNavigator = MockHomeNavigator();
    mockHapticsService = MockHapticsService();
    mockResourceResolver = MockResourceResolver();

    when(() => profileCubit.stream).thenAnswer((_) => const Stream<ProfileState>.empty());
    when(() => profileCubit.state).thenReturn(const ProfileState.initial());
    when(() => mockAuthBloc.state).thenReturn(const AuthState.initial());
    when(() => sessionCompletedCubit.stream).thenAnswer((_) => const Stream<SessionCompletedState>.empty());
    when(() => sessionCompletedCubit.state).thenReturn(const SessionCompletedState.waiting());
    when(() => sessionCompletedCubit.watchProgress(any(), any())).thenAnswer((_) async {});
    when(() => sessionCompletedCubit.cancel()).thenAnswer((_) async {});
    when(() => sessionCompletedCubit.close()).thenAnswer((_) async {});
    when(() => mockServices.hapticsService).thenReturn(mockHapticsService);
    when(() => mockServices.homeNavigator).thenReturn(mockHomeNavigator);
    when(() => mockServices.resourceResolver).thenReturn(mockResourceResolver);
    when(() => mockResourceResolver.resolveStoragePath(any()))
        .thenAnswer((_) async => 'https://example.com/profile.jpg');

    GetIt.I.registerFactory<SessionCompletedCubit>(() => sessionCompletedCubit);
  });

  tearDown(() => GetIt.I.reset());

  testWidgets('shows the signed-out view without watching progress', (tester) async {
    await pumpScreen(tester, Faker().createSessionEntity());

    expect(find.byType(SignedOutCompletedView), findsOneWidget);
    verifyNever(() => sessionCompletedCubit.watchProgress(any(), any()));
  });

  testWidgets('starts watching progress and shows the result before the profile loads', (
    tester,
  ) async {
    final session = Faker().createSessionEntity();
    signIn('profile-1');
    when(() => profileCubit.state).thenReturn(const ProfileState.loading());

    await pumpScreen(tester, session);

    verify(() => sessionCompletedCubit.watchProgress('profile-1', session.id)).called(1);
    expect(find.byType(SessionResult), findsOneWidget);
    expect(find.byType(AppLoadingDisplay), findsNothing);
  });

  testWidgets('does not watch progress when the loaded profile has stats turned off', (tester) async {
    final profile = Faker().createProfile().copyWith(settings: quietSettings);
    signIn(profile.id);
    when(() => profileCubit.state).thenReturn(ProfileState.loaded(profile: profile));

    await pumpScreen(tester, Faker().createSessionEntity());

    verifyNever(() => sessionCompletedCubit.watchProgress(any(), any()));
  });

  testWidgets('cancels watching when the profile loads with stats turned off', (tester) async {
    final profile = Faker().createProfile().copyWith(settings: quietSettings);
    final profileStates = StreamController<ProfileState>.broadcast();
    addTearDown(profileStates.close);
    signIn(profile.id);
    when(() => profileCubit.state).thenReturn(const ProfileState.loading());
    when(() => profileCubit.stream).thenAnswer((_) => profileStates.stream);

    await pumpScreen(tester, Faker().createSessionEntity());
    verify(() => sessionCompletedCubit.watchProgress(profile.id, any())).called(1);

    final loaded = ProfileState.loaded(profile: profile);
    when(() => profileCubit.state).thenReturn(loaded);
    profileStates.add(loaded);
    await tester.pump();

    verify(() => sessionCompletedCubit.cancel()).called(1);
  });

  testWidgets('keeps watching when the profile loads with stats turned on', (tester) async {
    final profile = Faker().createProfile().copyWith(
      settings: quietSettings.copyWith(statsEnabled: true),
    );
    final profileStates = StreamController<ProfileState>.broadcast();
    addTearDown(profileStates.close);
    signIn(profile.id);
    when(() => profileCubit.state).thenReturn(const ProfileState.loading());
    when(() => profileCubit.stream).thenAnswer((_) => profileStates.stream);

    await pumpScreen(tester, Faker().createSessionEntity());
    final loaded = ProfileState.loaded(profile: profile);
    when(() => profileCubit.state).thenReturn(loaded);
    profileStates.add(loaded);
    await tester.pump();

    verify(() => sessionCompletedCubit.watchProgress(profile.id, any())).called(1);
    verifyNever(() => sessionCompletedCubit.cancel());
  });

  testWidgets('shows the result without an error when the profile fails to load', (tester) async {
    signIn('profile-1');
    when(() => profileCubit.state).thenReturn(const ProfileState.error());

    await pumpScreen(tester, Faker().createSessionEntity());

    expect(find.byType(SessionResult), findsOneWidget);
    expect(find.byType(AppErrorDisplay), findsNothing);
  });

  testWidgets('shows the signed-in view while waiting for the record', (tester) async {
    final profile = Faker().createProfile().copyWith(settings: quietSettings);
    signIn(profile.id);
    when(() => profileCubit.state).thenReturn(ProfileState.loaded(profile: profile));

    await pumpScreen(tester, Faker().createSessionEntity());

    expect(find.byType(SignedInCompletedView), findsOneWidget);
    expect(find.byType(SessionResult), findsOneWidget);
  });

  testWidgets('passes the stats change to the view on progress', (tester) async {
    final profile = Faker().createProfile().copyWith(settings: quietSettings);
    final change = SessionStatsChange(
      sessionId: 's',
      before: const ProfileStatsReport(),
      after: const ProfileStatsReport(),
      appliedAt: DateTime(2026),
    );
    signIn(profile.id);
    when(() => profileCubit.state).thenReturn(ProfileState.loaded(profile: profile));
    when(() => sessionCompletedCubit.state).thenReturn(SessionCompletedState.progress(change: change));

    await pumpScreen(tester, Faker().createSessionEntity());

    final view = tester.widget<SignedInCompletedView>(find.byType(SignedInCompletedView));
    expect(view.statsChange, change);
  });

  testWidgets('shows the result without stats or error when unavailable', (tester) async {
    final profile = Faker().createProfile().copyWith(settings: quietSettings);
    signIn(profile.id);
    when(() => profileCubit.state).thenReturn(ProfileState.loaded(profile: profile));
    when(() => sessionCompletedCubit.state).thenReturn(const SessionCompletedState.unavailable());

    await pumpScreen(tester, Faker().createSessionEntity());

    final view = tester.widget<SignedInCompletedView>(find.byType(SignedInCompletedView));
    expect(view.statsChange, isNull);
    expect(find.byType(AppErrorDisplay), findsNothing);
  });

  testWidgets('goes home when the okay button is tapped', (tester) async {
    when(() => mockHomeNavigator.navigateToHome(type: .go, gradientTransition: true)).thenAnswer((_) async {});

    await pumpScreen(tester, Faker().createSessionEntity());
    await tester.tap(find.byKey(const Key('session_completed_screen_okay_button')));
    await tester.pump();

    verify(() => mockHomeNavigator.navigateToHome(type: .go, gradientTransition: true)).called(1);
  });
}
