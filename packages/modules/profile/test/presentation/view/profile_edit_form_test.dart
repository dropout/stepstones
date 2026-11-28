import 'dart:convert';

import 'package:faker/faker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nock/nock.dart';
import 'package:profile/src/presentation/view/form_builder_profile_image_picker.dart';
import 'package:profile/src/presentation/viewmodel/profile_image_picker_cubit.dart';
import 'package:provider/provider.dart';

import 'package:core/core.dart';
import 'package:core/testing.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/public/model/profile.dart';
import 'package:profile/src/presentation/view/profile_edit_form.dart';
import 'package:profile/src/public/view/profile_image_placeholder.dart';

import '../../profile_test_helper.dart';

void main() {
  group('ProfileEditForm', () {
    late Profile profile;
    late MockServices mockServices;
    late MockCrashlyticsService mockCrashlyticsService;
    late MockResourceResolver mockResourceResolver;
    late MockSafeImageDetectorFactory mockSafeImageDetectorFactory;
    late MockSafeImageDetector safeImageDetector;

    setUpAll(() async {
      nock.init();
    });

    setUp(() {
      profile = Faker().createProfile();

      mockServices = MockServices();

      mockCrashlyticsService = MockCrashlyticsService();
      mockResourceResolver = MockResourceResolver();
      mockSafeImageDetectorFactory = MockSafeImageDetectorFactory();
      safeImageDetector = MockSafeImageDetector();

      when(() => mockServices.crashlyticsService).thenReturn(mockCrashlyticsService);
      when(() => mockSafeImageDetectorFactory.create()).thenAnswer((_) async => safeImageDetector);
      GetIt.I.registerFactory<ProfileImagePickerCubit>(
        () => ProfileImagePickerCubit(
          safeImageDetectorFactory: mockSafeImageDetectorFactory,
          crashlyticsService: mockCrashlyticsService,
        ),
      );
      when(() => mockServices.resourceResolver).thenReturn(mockResourceResolver);
      when(() => mockServices.imageCacheManager).thenReturn(FakeImageCacheManager());
      when(() => mockResourceResolver.resolveStoragePath(any())).thenAnswer((_) async => faker.profilePhotoUrl());

      nock.cleanAll();
    });

    tearDown(() => GetIt.I.reset());

    testWidgets('renders all form fields with default values', (WidgetTester tester) async {
      final profileWithoutPhoto = profile.copyWith(photoBlurhash: null);

      await tester.pumpWidget(
        MultiProvider(
          providers: [Provider<Services>(create: (context) => mockServices)],
          child: MaterialApp(
            localizationsDelegates: ProfileTestHelper.getProfileLocalizationDelegates(),
            home: Material(
              child: SingleChildScrollView(child: ProfileEditForm(profile: profileWithoutPhoto)),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final formBuilderImagePicker = tester.widget<FormBuilderProfileImagePicker>(
        find.byKey(const Key('profile_edit_form_image_picker')),
      );

      expect(formBuilderImagePicker.profile, profileWithoutPhoto);

      expect(find.text(profileWithoutPhoto.firstName), findsOneWidget);
      expect(find.text(profileWithoutPhoto.lastName), findsOneWidget);
      expect(find.byType(FormBuilderTextField), findsNWidgets(2));
    });

    testWidgets('can react to firstName and lastName input changes', (WidgetTester tester) async {
      // Configure global http client mock
      // to return a 1x1 pixel image for the default profile image URL
      nock('https://firebasestorage.googleapis.com')
          .get('/v0/b/dhyana-timer.appspot.com/o/profiles%2Fdefault%2Fphoto.jpg')
        ..query({'alt': 'media', 'token': '0d5bb454-7ce3-4f27-9ccf-7822fd559bb4'})
        ..reply(
          200,
          base64Decode(
            'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAABGdBTUEAALGPC/xhBQAAADhlWElmTU0AKgAAAAgAAYdpAAQAAAABAAAAGgAAAAAAAqACAAQAAAABAAAAAaADAAQAAAABAAAAAQAAAADa6r/EAAAAC0lEQVQIHWNgAAIAAAUAAY27m/MAAAAASUVORK5CYII=',
          ),
          headers: {'Content-Type': 'image/jpeg', 'Cache-Control': 'no-cache'},
        );

      bool onFormChanged = false;
      GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

      await tester
          .runAsync(() async {
            await tester.pumpWidget(
              MultiProvider(
                providers: [Provider<Services>(create: (context) => mockServices)],
                child: MaterialApp(
                  localizationsDelegates: ProfileTestHelper.getProfileLocalizationDelegates(),
                  home: Material(
                    child: SingleChildScrollView(
                      child: ProfileEditForm(
                        profile: profile,
                        formStateKey: formKey,
                        onChanged: () {
                          onFormChanged = true;
                        },
                      ),
                    ),
                  ),
                ),
              ),
            );
            await tester.pumpAndSettle();
          })
          .then((_) async {
            final formBuilderImagePicker = tester.widget<FormBuilderProfileImagePicker>(
              find.byKey(const Key('profile_edit_form_image_picker')),
            );
            expect(formBuilderImagePicker.profile, profile);

            final firstNameFieldFinder = find.descendant(
              of: find.byKey(const Key('profile_edit_form_first_name_input')),
              matching: find.byType(TextField),
            );
            expect(firstNameFieldFinder, findsOneWidget);
            await tester.ensureVisible(firstNameFieldFinder);
            await tester.pumpAndSettle();
            await tester.enterText(firstNameFieldFinder, 'TestFirstName');
            await tester.pumpAndSettle();

            final lastNameFinder = find.descendant(
              of: find.byKey(const Key('profile_edit_form_last_name_input')),
              matching: find.byType(TextField),
            );
            expect(lastNameFinder, findsOneWidget);
            await tester.ensureVisible(lastNameFinder);
            await tester.pumpAndSettle();
            await tester.enterText(lastNameFinder, 'TestLastName');

            FormBuilderState formBuildState = formKey.currentState!;
            formBuildState.save();
            await tester.pumpAndSettle();

            expect(onFormChanged, isTrue);
            expect(find.text('TestFirstName'), findsOneWidget);
            expect(find.text('TestLastName'), findsOneWidget);
            expect(formBuildState.value['firstName'], 'TestFirstName');
            expect(formBuildState.value['lastName'], 'TestLastName');
          });
    });
    testWidgets('updates the placeholder initial live while keeping its color', (WidgetTester tester) async {
      final profileWithoutPhoto = profile.copyWith(photoBlurhash: null, firstName: 'Anna');

      await tester.pumpWidget(
        MultiProvider(
          providers: [Provider<Services>(create: (context) => mockServices)],
          child: MaterialApp(
            localizationsDelegates: ProfileTestHelper.getProfileLocalizationDelegates(),
            home: Material(
              child: SingleChildScrollView(child: ProfileEditForm(profile: profileWithoutPhoto)),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      placeholderColor() {
        final box = tester.widget<DecoratedBox>(
          find.descendant(of: find.byType(ProfileImagePlaceholder), matching: find.byType(DecoratedBox)).first,
        );
        return (box.decoration as BoxDecoration).color;
      }

      final initialColor = placeholderColor();
      expect(find.descendant(of: find.byType(ProfileImagePlaceholder), matching: find.text('A')), findsOneWidget);

      final firstNameFieldFinder = find.descendant(
        of: find.byKey(const Key('profile_edit_form_first_name_input')),
        matching: find.byType(TextField),
      );
      await tester.enterText(firstNameFieldFinder, 'zoltan');
      await tester.pumpAndSettle();

      expect(find.descendant(of: find.byType(ProfileImagePlaceholder), matching: find.text('Z')), findsOneWidget);
      expect(placeholderColor(), initialColor);

      await tester.enterText(firstNameFieldFinder, '');
      await tester.pumpAndSettle();

      final lastNameInitial = profileWithoutPhoto.lastName.trim()[0].toUpperCase();
      expect(
        find.descendant(of: find.byType(ProfileImagePlaceholder), matching: find.text(lastNameInitial)),
        findsOneWidget,
      );
    });
  }); // end of group ProfileEditForm
} // end of main
