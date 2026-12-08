import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:faker/faker.dart';
import 'package:get_it/get_it.dart';
import 'package:profile/l10n/profile_localizations.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/presentation/view/form_builder_profile_image_picker.dart';
import 'package:profile/src/presentation/view/profile_basics_fields.dart';
import 'package:profile/src/presentation/view/profile_location_field.dart';
import 'package:profile/src/presentation/view/wizard/onboarding_features_step.dart';
import 'package:profile/src/presentation/view/wizard/onboarding_wizard_step_indicator.dart';
import 'package:profile/src/presentation/view/screen/onboarding_wizard_screen.dart';

import 'package:profile/src/presentation/viewmodel/onboarding_wizard_cubit.dart';
import 'package:profile/src/presentation/viewmodel/profile_edit_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter/widgets.dart'
    show
        AnimatedOpacity,
        AnimatedSwitcher,
        EditableText,
        IgnorePointer,
        Key,
        Locale,
        Offset,
        Overlay,
        OverlayEntry,
        Size,
        Text;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_image_network/mocktail_image_network.dart';
import 'package:profile/src/public/model/profile.dart';
import 'package:profile/src/public/model/profile_settings.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:profile/src/presentation/viewmodel/profile_image_picker_cubit.dart';

import '../../profile_mock_definitions.dart';
import '../../profile_test_helper.dart';

void main() {
  group('OnboardingWizardScreen Tests', () {
    late MockProfileEditCubit mockProfileEditCubit;
    late Services mockServices;
    late CrashlyticsService mockCrashlyticsService;
    late HapticsService mockHapticsService;

    setUpAll(() {
      registerFallbackValue(ProfileEditState.initial());
      registerFallbackValue(Faker().createProfile());
    });

    setUp(() {
      GetIt.I.registerFactory<ProfileEditCubit>(() => mockProfileEditCubit);
      // Picker renders nothing, so these tests stay focused on the screen.
      GetIt.I.registerFactory<ProfileImagePickerCubit>(
        () => MockProfileImagePickerCubit.withState(const ProfileImagePickerState.error()),
      );

      mockProfileEditCubit = MockProfileEditCubit();
      mockCrashlyticsService = MockCrashlyticsService();
      mockHapticsService = MockHapticsService();
      mockServices = MockServices();

      when(() => mockServices.crashlyticsService).thenReturn(mockCrashlyticsService);
      when(() => mockServices.hapticsService).thenReturn(mockHapticsService);
      when(() => mockServices.analyticsService).thenReturn(MockAnalyticsService());
      when(() => mockHapticsService.tap()).thenReturn(null);
      when(() => mockHapticsService.success()).thenReturn(null);
      when(() => mockHapticsService.error()).thenReturn(null);
    });

    tearDown(() {
      GetIt.I.reset();
    });

    testWidgets('will load profile on init', (WidgetTester tester) async {
      when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.initial());
      when(() => mockProfileEditCubit.stream)
          .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.initial()]));

      await tester.pumpWidget(
        ProfileTestHelper.withLocalizationProvider(
          BlocProvider<ProfileEditCubit>(
            create: (context) => mockProfileEditCubit,
            child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
          ),
        ),
      );

      verify(() => mockProfileEditCubit.loadProfile('test_profile_id')).called(1);
    });

    testWidgets('can display a loading state', (WidgetTester tester) async {
      when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loading());
      when(() => mockProfileEditCubit.stream)
          .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loading()]));

      await tester.pumpWidget(
        ProfileTestHelper.withLocalizationProvider(
          BlocProvider<ProfileEditCubit>(
            create: (context) => mockProfileEditCubit,
            child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
          ),
        ),
      );
      expect(find.byType(AppLoadingDisplay), findsOneWidget);
    });

    testWidgets('can display an error state', (WidgetTester tester) async {
      when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.error());
      when(() => mockProfileEditCubit.stream)
          .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.error()]));

      await tester.pumpWidget(
        ProfileTestHelper.withLocalizationProvider(
          BlocProvider<ProfileEditCubit>(
            create: (context) => mockProfileEditCubit,
            child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
          ),
        ),
      );
      expect(find.byType(AppErrorDisplay), findsOneWidget);
      // Error state must stay escapable even on first sign-in.
      expect(find.byType(CustomBackButton), findsOneWidget);
    });

    testWidgets('can display loaded state', (WidgetTester tester) async {
      await mockNetworkImages(() async {
        final Profile profile = Faker().createProfile();

        when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
        when(() => mockProfileEditCubit.stream)
            .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));

        await tester.pumpWidget(
          ProfileTestHelper.withLocalizationProvider(
            MultiProvider(
              providers: [
                Provider<Services>.value(value: mockServices),
                BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
              ],
              child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byKey(const Key('onboarding_wizard_intro_message')), findsOneWidget);
        expect(find.byType(ProfileBasicsFields), findsNothing);
        expect(find.byType(OnboardingWizardStepIndicator), findsOneWidget);
        final indicator = tester.widget<AnimatedSmoothIndicator>(find.byType(AnimatedSmoothIndicator));
        expect(indicator.count, 4);
        expect(indicator.activeIndex, 0);
        expect(find.byType(AnimatedSwitcher), findsWidgets);
        expect(
          tester.getBottomLeft(find.byType(OnboardingWizardStepIndicator)).dy,
          lessThanOrEqualTo(tester.getTopLeft(find.byType(AppButton)).dy),
        );
        for (final step in ['intro', 'basics', 'features', 'location']) {
          expect(find.byKey(Key('onboarding_wizard_step_$step')), findsOneWidget);
        }
        expect(find.text('ELLENŐRZÉS'), findsOneWidget);

        await tester.tap(find.byType(AppButton));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 30));
        expect(find.byKey(const Key('onboarding_wizard_intro_message')), findsOneWidget);
        expect(find.byType(ProfileBasicsFields), findsOneWidget);
        expect(tester.widget<AnimatedSmoothIndicator>(find.byType(AnimatedSmoothIndicator)).activeIndex, 1);
        await tester.pumpAndSettle();

        expect(find.byType(ProfileBasicsFields), findsOneWidget);
        expect(find.byType(ProfileLocationField), findsNothing);
        expect(find.byType(OnboardingWizardStepIndicator), findsOneWidget);
        final l10n = ProfileLocalizations.of(tester.element(find.byType(OnboardingWizardScreen)));
        expect(find.text(l10n.profileWizardStepLabel(2, 4)), findsNothing);
        expect(find.text(l10n.profileBasicsTitle), findsOneWidget);
        expect(find.text(l10n.profileBasicsDescription), findsOneWidget);
        expect(find.byType(AppButton), findsOneWidget);
        expect(find.text('TOVÁBB'), findsOneWidget);
      });
    });

    testWidgets('caps content width on wide screens', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await mockNetworkImages(() async {
        final profile = Faker().createProfile();
        when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
        when(() => mockProfileEditCubit.stream)
            .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));

        await tester.pumpWidget(
          ProfileTestHelper.withLocalizationProvider(
            MultiProvider(
              providers: [
                Provider<Services>.value(value: mockServices),
                BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
              ],
              child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final card = tester.getRect(find.byType(AppCard).first);
        // Content column is maxContentWidth wide, inset by the screen padding on both sides.
        expect(card.width, DesignSpec.maxContentWidth - 2 * DesignSpec.space16);
        expect(card.center.dx, 512);
      });
    });

    testWidgets('hides the bottom action while the keyboard is open', (WidgetTester tester) async {
      addTearDown(tester.view.resetViewInsets);
      await mockNetworkImages(() async {
        final profile = Faker().createProfile();
        when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
        when(() => mockProfileEditCubit.stream)
            .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));

        await tester.pumpWidget(
          ProfileTestHelper.withLocalizationProvider(
            MultiProvider(
              providers: [
                Provider<Services>.value(value: mockServices),
                BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
              ],
              child: ShaderRenderingScope(
                enabled: false,
                child: OnboardingWizardScreen(profileId: 'test_profile_id', initialStep: OnboardingWizardStep.basics),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        double actionOpacity() => tester
            .widget<AnimatedOpacity>(find.ancestor(of: find.byType(AppButton), matching: find.byType(AnimatedOpacity)))
            .opacity;
        bool actionIgnored() => tester
            .widget<IgnorePointer>(
              find.ancestor(of: find.byType(AnimatedOpacity), matching: find.byType(IgnorePointer)).first,
            )
            .ignoring;
        expect(actionOpacity(), 1.0);
        expect(actionIgnored(), isFalse);

        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await tester.pump();
        expect(actionOpacity(), 0.0);
        expect(actionIgnored(), isTrue);

        tester.view.resetViewInsets();
        await tester.pumpAndSettle();
        expect(actionOpacity(), 1.0);
        expect(actionIgnored(), isFalse);
      });
    });

    testWidgets('next on the first name field moves focus to the second, done closes the keyboard', (
      WidgetTester tester,
    ) async {
      await mockNetworkImages(() async {
        final profile = Faker().createProfile();
        when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
        when(() => mockProfileEditCubit.stream)
            .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));

        await tester.pumpWidget(
          ProfileTestHelper.withLocalizationProvider(
            // Text fields need an Overlay for their selection handles.
            Overlay(
              initialEntries: [
                OverlayEntry(
                  builder: (_) => MultiProvider(
                    providers: [
                      Provider<Services>.value(value: mockServices),
                      BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
                    ],
                    child: ShaderRenderingScope(
                      enabled: false,
                      child: OnboardingWizardScreen(
                        profileId: 'test_profile_id',
                        initialStep: OnboardingWizardStep.basics,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        await tester.pumpAndSettle();

        EditableText field(int index) => tester.widget<EditableText>(find.byType(EditableText).at(index));
        expect(find.byType(EditableText), findsNWidgets(2));
        expect(field(0).textInputAction, TextInputAction.next);
        expect(field(1).textInputAction, TextInputAction.done);

        await tester.showKeyboard(find.byType(EditableText).at(0));
        expect(field(0).focusNode.hasFocus, isTrue);

        await tester.testTextInput.receiveAction(TextInputAction.next);
        await tester.pump();
        expect(field(0).focusNode.hasFocus, isFalse);
        expect(field(1).focusNode.hasFocus, isTrue);

        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pump();
        expect(field(1).focusNode.hasFocus, isFalse);
      });
    });

    testWidgets('indicator navigation preserves edits and requires saving basics', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await mockNetworkImages(() async {
        final profile = Faker().createProfile();
        void Function(Profile)? completeSave;
        void Function(Object?, StackTrace)? failSave;
        when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
        when(() => mockProfileEditCubit.stream)
            .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));
        when(
          () => mockProfileEditCubit.updateProfile(
            profile: any(named: 'profile'),
            formData: any(named: 'formData'),
            onComplete: any(named: 'onComplete'),
            onError: any(named: 'onError'),
            completeProfile: any(named: 'completeProfile'),
          ),
        ).thenAnswer((invocation) {
          completeSave = invocation.namedArguments[#onComplete] as void Function(Profile);
          failSave = invocation.namedArguments[#onError] as void Function(Object?, StackTrace);
        });
        when(
          () => mockProfileEditCubit.updateProfileSettings(
            profile: any(named: 'profile'),
            settingsFormData: any(named: 'settingsFormData'),
            onComplete: any(named: 'onComplete'),
            onError: any(named: 'onError'),
          ),
        ).thenAnswer((invocation) {
          (invocation.namedArguments[#onComplete] as void Function(ProfileSettings))(profile.settings);
        });

        await tester.pumpWidget(
          ProfileTestHelper.withLocalizationProvider(
            Overlay(
              initialEntries: [
                OverlayEntry(
                  builder: (_) => MultiProvider(
                    providers: [
                      Provider<Services>.value(value: mockServices),
                      BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
                    ],
                    child: ShaderRenderingScope(
                      enabled: false,
                      child: OnboardingWizardScreen(profileId: 'test_profile_id'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        await tester.pumpAndSettle();

        final intro = find.byKey(const Key('onboarding_wizard_step_intro'));
        final basics = find.byKey(const Key('onboarding_wizard_step_basics'));
        final location = find.byKey(const Key('onboarding_wizard_step_location'));
        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('onboarding_wizard_intro_message')), findsOneWidget);
        expect(find.byType(ProfileBasicsFields), findsNothing);
        await tester.tap(basics);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileBasicsFields), findsOneWidget);
        expect(find.byType(ProfileLocationField), findsNothing);
        final l10n = ProfileLocalizations.of(tester.element(find.byType(OnboardingWizardScreen)));
        final headlineStyle = tester.widget<Text>(find.text(l10n.profileBasicsTitle)).style;
        final descriptionStyle = tester.widget<Text>(find.text(l10n.profileBasicsDescription)).style;

        await tester.tap(intro);
        await tester.pump(const Duration(milliseconds: 20));
        await tester.tap(basics);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileBasicsFields), findsOneWidget);

        await tester.drag(find.byKey(const Key('default_screen_setup_custom_scroll_view')), const Offset(0, -500));
        await tester.pumpAndSettle();
        final firstName = find.descendant(
          of: find.byKey(const Key('profile_edit_form_first_name_input')),
          matching: find.byType(EditableText),
        );
        expect(
          tester.getBottomLeft(firstName).dy,
          lessThan(tester.getTopLeft(find.byType(OnboardingWizardStepIndicator)).dy),
        );
        await tester.ensureVisible(firstName);
        await tester.enterText(firstName, '');
        tester.testTextInput.hide();
        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileLocationField), findsNothing);
        expect(completeSave, isNull);

        await tester.enterText(firstName, 'Alice');
        tester.testTextInput.hide();
        final imageData = Uint8List.fromList([1, 2, 3]);
        tester
            .state<FormBuilderImagePickerState>(find.byKey(const Key('profile_edit_form_image_picker')))
            .didChange(imageData);
        await tester.pump();
        await tester.tap(intro);
        await tester.pumpAndSettle();
        await tester.tap(basics);
        await tester.pumpAndSettle();
        expect(tester.widget<EditableText>(firstName).controller.text, 'Alice');
        expect(
          tester.state<FormBuilderImagePickerState>(find.byKey(const Key('profile_edit_form_image_picker'))).value,
          imageData,
        );

        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(completeSave, isNull);
        await tester.tap(find.byType(AppButton));
        await tester.pumpAndSettle();
        expect(completeSave, isNotNull);
        final savedData =
            verify(
                  () => mockProfileEditCubit.updateProfile(
                    profile: profile,
                    formData: captureAny(named: 'formData'),
                    onComplete: any(named: 'onComplete'),
                    onError: any(named: 'onError'),
                    completeProfile: true,
                  ),
                ).captured.single
                as Map<String, dynamic>;
        expect(savedData['firstName'], 'Alice');
        expect(savedData['imageData'], imageData);
        expect(find.byType(ProfileLocationField), findsNothing);
        await tester.tap(intro);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileBasicsFields), findsOneWidget);

        failSave!(Exception('save failed'), StackTrace.current);
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AppButton));
        await tester.pumpAndSettle();
        expect(find.byType(ProfileLocationField), findsNothing);
        completeSave!(profile);
        await tester.pumpAndSettle();
        expect(find.byType(OnboardingFeaturesStep), findsOneWidget);
        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileLocationField), findsNothing);
        await tester.tap(find.byType(AppButton));
        await tester.pumpAndSettle();
        expect(find.byType(ProfileLocationField), findsOneWidget);
        expect(tester.widget<Text>(find.text(l10n.locationPitchTitle)).style, headlineStyle);
        expect(tester.widget<Text>(find.text(l10n.locationPitchBody)).style, descriptionStyle);
        final coreL10n = CoreLocalizations.of(tester.element(find.byType(OnboardingWizardScreen)));
        expect(find.text(coreL10n.locationInputRationaleTitle), findsNothing);
        const city = Location(name: 'Budapest', latLng: LatLng(latitude: 47.5, longitude: 19.0), geoHash: 'u2m');
        final cityField = find.byKey(const Key('profile_edit_form_location_input'));
        tester.state<FormBuilderCitySelectorState>(cityField).didChange(city);
        await tester.pump();
        expect(find.byType(AppMap), findsOneWidget);
        await tester.tap(intro);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('onboarding_wizard_intro_message')), findsOneWidget);
        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileLocationField), findsOneWidget);
        expect(tester.state<FormBuilderCitySelectorState>(cityField).value, city);
        await tester.tap(basics);
        await tester.pumpAndSettle();
        await tester.enterText(firstName, 'Bob');
        tester.testTextInput.hide();
        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(find.byType(ProfileBasicsFields), findsOneWidget);
        await tester.tap(intro);
        await tester.pumpAndSettle();
        await tester.tap(location);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('onboarding_wizard_intro_message')), findsOneWidget);
        await tester.tap(basics);
        await tester.pumpAndSettle();
        expect(tester.widget<EditableText>(firstName).controller.text, 'Bob');
      });
    });

    testWidgets('can handle form submission', (WidgetTester tester) async {
      await mockNetworkImages(() async {
        final Profile profile = Faker().createProfile();

        when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
        when(() => mockProfileEditCubit.stream)
            .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));

        await tester.pumpWidget(
          ProfileTestHelper.withLocalizationProvider(
            MultiProvider(
              providers: [
                Provider<Services>.value(value: mockServices),
                BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
              ],
              child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
            ),
          ),
        );

        await tester.tap(find.byType(AppButton)); // intro
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AppButton));
        await tester.pumpAndSettle();

        verify(
          () => mockProfileEditCubit.updateProfile(
            profile: profile,
            formData: any(named: 'formData'),
            onComplete: any(named: 'onComplete', that: isA<Function(Profile)>()),
            onError: any(named: 'onError', that: isA<Function(Object?, StackTrace)>()),
            completeProfile: true,
          ),
        ).called(1);
      });
    });

    Future<void> pumpWizardThroughBasics(WidgetTester tester, Profile profile) async {
      when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
      when(() => mockProfileEditCubit.stream)
          .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));
      when(
        () => mockProfileEditCubit.updateProfile(
          profile: any(named: 'profile'),
          formData: any(named: 'formData'),
          onComplete: any(named: 'onComplete'),
          onError: any(named: 'onError'),
          completeProfile: any(named: 'completeProfile'),
        ),
      ).thenAnswer((invocation) {
        (invocation.namedArguments[#onComplete] as void Function(Profile))(profile);
      });
      when(
        () => mockProfileEditCubit.updateProfileSettings(
          profile: any(named: 'profile'),
          settingsFormData: any(named: 'settingsFormData'),
          onComplete: any(named: 'onComplete'),
          onError: any(named: 'onError'),
        ),
      ).thenAnswer((invocation) {
        (invocation.namedArguments[#onComplete] as void Function(ProfileSettings))(profile.settings);
      });

      await tester.pumpWidget(
        ProfileTestHelper.withLocalizationProvider(
          MultiProvider(
            providers: [
              Provider<Services>.value(value: mockServices),
              BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
            ],
            child: ShaderRenderingScope(enabled: false, child: OnboardingWizardScreen(profileId: 'test_profile_id')),
          ),
        ),
      );

      await tester.tap(find.byType(AppButton)); // intro
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppButton)); // basics
      await tester.pumpAndSettle();
    }

    Future<void> setSwitch(WidgetTester tester, String key, bool value) async {
      tester
          .state<FormBuilderFieldState<FormBuilderField<bool>, bool>>(
            find.byWidgetPredicate((w) => w is FormBuilderField<bool> && w.name == key),
          )
          .didChange(value);
      await tester.pumpAndSettle();
    }

    testWidgets('shows the features step after basics are saved', (WidgetTester tester) async {
      await mockNetworkImages(() async {
        final profile = Faker().createProfile().copyWith(
          settings: const ProfileSettings(statsEnabled: false, usePresenceFeature: true),
        );
        await pumpWizardThroughBasics(tester, profile);

        expect(find.byType(OnboardingFeaturesStep), findsOneWidget);
        expect(find.byKey(const Key('onboarding_wizard_features_message')), findsOneWidget);
        final l10n = ProfileLocalizations.of(tester.element(find.byType(OnboardingWizardScreen)));
        for (final text in [
          l10n.onboardingFeaturesTitle,
          l10n.statsEnabledTitle,
          l10n.onboardingStatsExplanation,
          l10n.usePresenceFeatureTitle,
          l10n.onboardingPresenceExplanation,
        ]) {
          expect(find.text(text), findsOneWidget);
        }
        bool switchValue(String key) => tester
            .widget<FormBuilderField<bool>>(find.byWidgetPredicate((w) => w is FormBuilderField<bool> && w.name == key))
            .initialValue!;
        expect(switchValue(ProfileSettings.statsEnabledKey), isFalse);
        expect(switchValue(ProfileSettings.usePresenceFeatureKey), isTrue);
        expect(tester.widget<AnimatedSmoothIndicator>(find.byType(AnimatedSmoothIndicator)).activeIndex, 2);
        expect(find.text('TOVÁBB'), findsOneWidget);
      });
    });

    testWidgets('saves the settings and moves to location with presence on', (WidgetTester tester) async {
      await mockNetworkImages(() async {
        final profile = Faker().createProfile().copyWith(settings: const ProfileSettings());
        await pumpWizardThroughBasics(tester, profile);

        await setSwitch(tester, ProfileSettings.statsEnabledKey, false);
        await tester.tap(find.byType(AppButton));
        await tester.pumpAndSettle();

        final saved =
            verify(
                  () => mockProfileEditCubit.updateProfileSettings(
                    profile: profile,
                    settingsFormData: captureAny(named: 'settingsFormData'),
                    onComplete: any(named: 'onComplete'),
                    onError: any(named: 'onError'),
                  ),
                ).captured.single
                as Map<String, dynamic>;
        expect(saved[ProfileSettings.statsEnabledKey], isFalse);
        expect(saved[ProfileSettings.usePresenceFeatureKey], isTrue);
        expect(find.byType(ProfileLocationField), findsOneWidget);
        expect(find.text('BEFEJEZÉS'), findsOneWidget);
      });
    });

    testWidgets('finishes on the features step with presence off', (WidgetTester tester) async {
      await mockNetworkImages(() async {
        final profileNavigator = MockProfileNavigator();
        when(() => mockServices.profileNavigator).thenReturn(profileNavigator);
        when(() => profileNavigator.navigateToProfile(any(), type: .replace)).thenAnswer((_) async {});
        final profile = Faker().createProfile().copyWith(settings: const ProfileSettings());
        await pumpWizardThroughBasics(tester, profile);

        await setSwitch(tester, ProfileSettings.usePresenceFeatureKey, false);
        expect(find.text('BEFEJEZÉS'), findsOneWidget);
        await tester.tap(find.byType(AppButton));
        await tester.pumpAndSettle();

        final saved =
            verify(
                  () => mockProfileEditCubit.updateProfileSettings(
                    profile: profile,
                    settingsFormData: captureAny(named: 'settingsFormData'),
                    onComplete: any(named: 'onComplete'),
                    onError: any(named: 'onError'),
                  ),
                ).captured.single
                as Map<String, dynamic>;
        expect(saved[ProfileSettings.usePresenceFeatureKey], isFalse);
        verify(() => profileNavigator.navigateToProfile(profile.id, type: .replace)).called(1);
        expect(find.byType(ProfileLocationField), findsNothing);
      });
    });

    testWidgets('changing saved features locks location again', (WidgetTester tester) async {
      await mockNetworkImages(() async {
        final profile = Faker().createProfile().copyWith(settings: const ProfileSettings());
        await pumpWizardThroughBasics(tester, profile);
        await tester.tap(find.byType(AppButton)); // features
        await tester.pumpAndSettle();
        expect(find.byType(ProfileLocationField), findsOneWidget);

        await tester.tap(find.byKey(const Key('onboarding_wizard_step_features')));
        await tester.pumpAndSettle();
        await setSwitch(tester, ProfileSettings.statsEnabledKey, false);
        await tester.tap(find.byKey(const Key('onboarding_wizard_step_location')));
        await tester.pumpAndSettle();
        expect(find.byType(OnboardingFeaturesStep), findsOneWidget);
      });
    });

    for (final (intent, locale) in [
      for (final intent in OnboardingIntent.values)
        for (final locale in [const Locale('en'), const Locale('hu')]) (intent, locale),
    ]) {
      testWidgets('shows the ${intent.name} intro in ${locale.languageCode}', (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 600);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await mockNetworkImages(() async {
          final Profile profile = Faker().createProfile();
          when(() => mockProfileEditCubit.state).thenReturn(ProfileEditState.loaded(profile: profile));
          when(() => mockProfileEditCubit.stream)
              .thenAnswer((_) => Stream<ProfileEditState>.fromIterable([ProfileEditState.loaded(profile: profile)]));

          await tester.pumpWidget(
            ProfileTestHelper.withLocalizationProvider(
              MultiProvider(
                providers: [
                  Provider<Services>.value(value: mockServices),
                  BlocProvider<ProfileEditCubit>(create: (context) => mockProfileEditCubit),
                ],
                child: ShaderRenderingScope(
                  enabled: false,
                  child: OnboardingWizardScreen(profileId: 'test_profile_id', intent: intent),
                ),
              ),
              locale: locale,
            ),
          );
          await tester.pumpAndSettle();

          final l10n = ProfileLocalizations.of(tester.element(find.byType(OnboardingWizardScreen)));
          final expected = switch (intent) {
            OnboardingIntent.firstSignIn => l10n.onboardingWelcomeDescription,
            OnboardingIntent.completeProfile => l10n.profileWizardDescription,
          };
          expect(find.text(expected), findsOneWidget);
          final benefits = [
            l10n.onboardingBenefitChantingTitle,
            l10n.onboardingBenefitChanting,
            l10n.onboardingBenefitPresenceTitle,
            l10n.onboardingBenefitPresence,
            l10n.onboardingBenefitStatsTitle,
            l10n.onboardingBenefitStats,
          ];
          final wizardSteps = [
            l10n.profileWizardStepBasicsTitle,
            l10n.profileWizardStepBasics,
            l10n.profileWizardStepFeaturesTitle,
            l10n.profileWizardStepFeatures,
            l10n.profileWizardStepLocationTitle,
            l10n.profileWizardStepLocation,
          ];
          final isFirstSignIn = intent == OnboardingIntent.firstSignIn;
          for (final benefit in benefits) {
            expect(find.text(benefit), isFirstSignIn ? findsOneWidget : findsNothing);
          }
          for (final wizardStep in wizardSteps) {
            expect(find.text(wizardStep), isFirstSignIn ? findsNothing : findsOneWidget);
          }
          expect(find.text(l10n.onboardingCheckProfilePrompt), isFirstSignIn ? findsOneWidget : findsNothing);
          expect(find.text(l10n.profileWizardDuration), isFirstSignIn ? findsNothing : findsOneWidget);
          if (intent == OnboardingIntent.firstSignIn) {
            expect(
              tester.getTopLeft(find.text(l10n.onboardingCheckProfilePrompt)).dy,
              greaterThan(tester.getBottomLeft(find.text(benefits.last)).dy),
            );
            await tester.drag(find.byKey(const Key('default_screen_setup_custom_scroll_view')), const Offset(0, -500));
            await tester.pumpAndSettle();
            expect(
              tester.getBottomLeft(find.text(l10n.onboardingCheckProfilePrompt)).dy,
              lessThan(tester.getTopLeft(find.byType(OnboardingWizardStepIndicator)).dy),
            );
          }
          expect(find.text(locale.languageCode == 'en' ? 'CHECK' : 'ELLENŐRZÉS'), findsOneWidget);
          // Only the profile-button entry can be dismissed.
          expect(
            find.byType(CustomBackButton),
            intent == OnboardingIntent.completeProfile ? findsOneWidget : findsNothing,
          );
          expect(find.byType(CustomAppBar), intent == OnboardingIntent.completeProfile ? findsOneWidget : findsNothing);
        });
      });
    }
  });
}
