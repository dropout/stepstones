import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:faker/faker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/profile.dart';
import 'package:provider/provider.dart';
import 'package:session/src/data/datasource/faker_session_extension.dart';
import 'package:session/src/data/mapper/session_mapper.dart';
import 'package:session/src/domain/entity/session_entity.dart';
import 'package:session/src/public/view/session_result.dart';
import 'package:session/src/public/view/signed_in_completed_view.dart';
import 'package:social/social.dart';

import 'package:core/core.dart';
import 'package:core/testing.dart';

import '../../../session_mock_definitions.dart';
import '../../../session_test_helper.dart';

void main() {
  late MockServices mockServices;
  late MockResourceResolver mockResourceResolver;
  late MockPresenceCubit mockPresenceCubit;
  late MockLocationPromptCubit mockLocationPromptCubit;

  setUpAll(() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(SharedPreferencesKey.homeScreenState);
  });

  setUp(() {
    mockServices = MockServices();
    mockResourceResolver = MockResourceResolver();
    mockPresenceCubit = MockPresenceCubit();

    when(() => mockPresenceCubit.state).thenReturn(const PresenceState.initial());
    when(
      () => mockPresenceCubit.loadPresenceData(
        ownProfileId: any(named: 'ownProfileId'),
        limit: any(named: 'limit'),
        windowSize: any(named: 'windowSize'),
      ),
    ).thenAnswer((_) async {});
    GetIt.I.registerFactory<PresenceCubit>(() => mockPresenceCubit);

    mockLocationPromptCubit = MockLocationPromptCubit();
    when(() => mockLocationPromptCubit.state).thenReturn(const LocationPromptState.prompt());
    when(() => mockLocationPromptCubit.load()).thenAnswer((_) async {});
    GetIt.I.registerFactory<LocationPromptCubit>(() => mockLocationPromptCubit);

    when(() => mockServices.resourceResolver).thenReturn(mockResourceResolver);
    when(() => mockResourceResolver.resolveStoragePath(any())).thenAnswer((_) {
      return Future.value('https://example.com/profile.jpg');
    });
    when(() => mockServices.imageCacheManager).thenReturn(FakeImageCacheManager());
  });

  tearDown(() {
    GetIt.I.reset();
  });

  late Profile profile;

  Future<void> pumpView(
    WidgetTester tester, {
    required bool statsEnabled,
    required bool usePresence,
    bool withChange = true,
    Location? updatedLocation,
  }) async {
    final SessionEntity session = Faker().createSessionEntity();
    profile = Faker().createProfile().copyWith(location: updatedLocation);
    final change = withChange
        ? SessionStatsChange(
            sessionId: session.id,
            before: const ProfileStatsReport(),
            after: const ProfileStatsReport(),
            appliedAt: DateTime(2026),
          )
        : null;

    await tester.pumpWidget(
      Localizations(
        delegates: [...SessionTestHelper.getLocalizationDelegates(), SocialLocalizations.delegate],
        locale: const Locale('hu', 'HU'),
        child: Provider<Services>.value(
          value: mockServices,
          child: SignedInCompletedView(
            profile: profile,
            session: session.toApi(),
            statsChange: change,
            statsEnabled: statsEnabled,
            usePresenceFeature: usePresence,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('SignedInCompletedView settings', () {
    testWidgets('shows result, stats and presence when both enabled', (tester) async {
      await pumpView(tester, statsEnabled: true, usePresence: true);

      expect(find.byType(SessionResult), findsOneWidget);
      expect(find.byType(MilestoneProgressView), findsOneWidget);
      expect(find.byType(ProgressSummary), findsOneWidget);
      expect(find.byType(PresenceArea), findsOneWidget);
    });

    testWidgets('prompts only when other people appear in presence', (tester) async {
      final states = StreamController<PresenceState>();
      addTearDown(states.close);
      whenListen(mockPresenceCubit, states.stream, initialState: const PresenceState.loading());

      await pumpView(tester, statsEnabled: false, usePresence: true);

      expect(find.byType(LocationPromptCard), findsNothing);
      states.add(const PresenceState.loaded(presenceList: []));
      await tester.pump();
      expect(find.byType(LocationPromptCard), findsNothing);

      final presence = Presence(
        id: 'other',
        profile: const SocialProfile(id: 'other', firstName: 'Alex', lastName: 'Example'),
        startedAt: DateTime(2026),
      );
      states.add(PresenceState.loaded(presenceList: [presence]));
      await tester.pumpAndSettle();
      expect(find.byType(PresenceListItem), findsOneWidget);
      expect(find.byType(LocationPitch), findsOneWidget);

      states.add(PresenceState.loadingMore(presenceList: [presence]));
      await tester.pumpAndSettle();
      expect(find.byType(LocationPitch), findsOneWidget);

      states.add(const PresenceState.error());
      await tester.pumpAndSettle();
      expect(find.byType(LocationPromptCard), findsNothing);
    });

    testWidgets('does not prompt when a city is already set', (tester) async {
      when(() => mockPresenceCubit.state).thenReturn(
        PresenceState.loaded(
          presenceList: [
            Presence(
              id: 'other',
              profile: const SocialProfile(id: 'other', firstName: 'Alex', lastName: 'Example'),
              startedAt: DateTime(2026),
            ),
          ],
        ),
      );
      await pumpView(
        tester,
        statsEnabled: false,
        usePresence: true,
        updatedLocation: const Location(
          name: 'Budapest',
          latLng: LatLng(latitude: 47.4979, longitude: 19.0402),
          geoHash: 'u2mwd',
        ),
      );

      expect(find.byType(LocationPitch), findsNothing);
    });

    testWidgets('loads presence data for the updated profile', (tester) async {
      await pumpView(tester, statsEnabled: true, usePresence: true);

      verify(
        () => mockPresenceCubit.loadPresenceData(
          ownProfileId: profile.id,
          limit: 18,
          windowSize: const Duration(minutes: 120),
        ),
      ).called(1);
    });

    testWidgets('hides presence when presence feature disabled', (tester) async {
      await pumpView(tester, statsEnabled: true, usePresence: false);

      expect(find.byType(SessionResult), findsOneWidget);
      expect(find.byType(MilestoneProgressView), findsOneWidget);
      expect(find.byType(ProgressSummary), findsOneWidget);
      expect(find.byType(PresenceArea), findsNothing);
      expect(find.byType(LocationPromptCard), findsNothing);
      verifyNever(
        () => mockPresenceCubit.loadPresenceData(
          ownProfileId: any(named: 'ownProfileId'),
          limit: any(named: 'limit'),
          windowSize: any(named: 'windowSize'),
        ),
      );
    });

    testWidgets('hides stats until the stats change is available', (tester) async {
      await pumpView(tester, statsEnabled: true, usePresence: true, withChange: false);

      expect(find.byType(SessionResult), findsOneWidget);
      expect(find.byType(MilestoneProgressView), findsNothing);
      expect(find.byType(ProgressSummary), findsNothing);
      expect(find.byType(PresenceArea), findsOneWidget);
    });

    testWidgets('hides stats when stats disabled', (tester) async {
      await pumpView(tester, statsEnabled: false, usePresence: true);

      expect(find.byType(SessionResult), findsOneWidget);
      expect(find.byType(MilestoneProgressView), findsNothing);
      expect(find.byType(ProgressSummary), findsNothing);
      expect(find.byType(PresenceArea), findsOneWidget);
    });

    testWidgets('shows only the result when both disabled', (tester) async {
      await pumpView(tester, statsEnabled: false, usePresence: false);

      expect(find.byType(SessionResult), findsOneWidget);
      expect(find.byType(MilestoneProgressView), findsNothing);
      expect(find.byType(ProgressSummary), findsNothing);
      expect(find.byType(PresenceArea), findsNothing);
      expect(find.byType(SingleChildScrollView), findsNothing);
    });
  });
}
