import 'dart:async';

import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/public/api/profile_public_api.dart';
import 'package:profile/src/public/model/profile.dart';
import 'package:profile/src/public/viewmodel/profile_cubit.dart';

class _MockAuthPublicApi extends Mock implements AuthPublicApi {}

class _MockProfilePublicApi extends Mock implements ProfilePublicApi {}

void main() {
  late StreamController<AuthSession> sessions;
  late StreamController<Profile> profiles;
  late _MockAuthPublicApi authApi;
  late _MockProfilePublicApi profileApi;
  late ProfileCubit cubit;

  setUp(() {
    sessions = StreamController<AuthSession>();
    profiles = StreamController<Profile>.broadcast();
    authApi = _MockAuthPublicApi();
    profileApi = _MockProfilePublicApi();
    when(() => authApi.authSessionStream).thenAnswer((_) => sessions.stream);
    when(
      () => profileApi.getProfileStream('uid', filterCached: true),
    ).thenAnswer((_) => profiles.stream);
    cubit = ProfileCubit(
      authPublicApi: authApi,
      profilePublicApi: profileApi,
      crashlyticsService: MockCrashlyticsService(),
    );
  });

  tearDown(() async {
    await cubit.close();
    await sessions.close();
    await profiles.close();
  });

  test('reloads and exposes loading after signing back in', () async {
    final profile = Faker().createProfile().copyWith(id: 'uid');

    sessions.add(const (isAuthenticated: true, userId: 'uid'));
    await Future<void>.delayed(Duration.zero);
    profiles.add(profile);
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state, ProfileState.loaded(profile: profile));

    sessions.add(const (isAuthenticated: false, userId: null));
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state, const ProfileState.initial());

    sessions.add(const (isAuthenticated: true, userId: 'uid'));
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state, const ProfileState.loading());
    profiles.add(profile);
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state, ProfileState.loaded(profile: profile));
    verify(() => profileApi.getProfileStream('uid', filterCached: true)).called(2);
  });

  test('clears an existing profile on sign-out', () async {
    final profile = Faker().createProfile().copyWith(id: 'uid');
    sessions.add(const (isAuthenticated: true, userId: 'uid'));
    await Future<void>.delayed(Duration.zero);
    profiles.add(profile);
    await Future<void>.delayed(Duration.zero);

    sessions.add(const (isAuthenticated: false, userId: null));
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state, const ProfileState.initial());
  });
}
