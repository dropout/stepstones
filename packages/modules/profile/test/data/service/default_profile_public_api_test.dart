import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/data/mapper/profile_mapper.dart';
import 'package:profile/src/data/mapper/session_stats_change_mapper.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';
import 'package:profile/src/domain/repository/session_stats_change_repository.dart';
import 'package:profile/src/data/service/default_profile_public_api.dart';
import 'package:profile/src/domain/repository/profile_repository.dart';
import 'package:profile/src/domain/repository/stats_audit_repository.dart';
import 'package:profile/src/domain/usecase/load_profile_stream_use_case.dart';
import 'package:profile/src/domain/usecase/load_profile_use_case.dart';
import 'package:profile/src/profile_di.dart';
import 'package:profile/src/public/api/profile_public_api.dart';

import '../../profile_mock_definitions.dart';


void main() {
  late MockLoadProfileUseCase loadProfile;
  late MockLoadProfileStreamUseCase loadProfileStream;
  late MockSessionStatsChangeRepository statsChanges;
  late DefaultProfilePublicApi api;

  setUp(() {
    loadProfile = MockLoadProfileUseCase();
    loadProfileStream = MockLoadProfileStreamUseCase();
    statsChanges = MockSessionStatsChangeRepository();
    api = DefaultProfilePublicApi(
      loadProfileUseCase: loadProfile,
      loadProfileStreamUseCase: loadProfileStream,
      sessionStatsChangeRepository: statsChanges,
    );
  });

  test('loads and maps a profile with the cache preference', () async {
    final entity = Faker().createProfileEntity();
    when(() => loadProfile.execute(entity.id, preferCache: true)).thenAnswer((_) async => entity);

    expect(await api.getProfile(entity.id, preferCache: true), entity.toApi());
    verify(() => loadProfile.execute(entity.id, preferCache: true)).called(1);
  });

  test('maps profile stream events and forwards the cache filter', () async {
    final entity = Faker().createProfileEntity();
    when(() => loadProfileStream.execute(entity.id, filterCached: true)).thenAnswer((_) => Stream.value(entity));

    expect(await api.getProfileStream(entity.id, filterCached: true).toList(), [entity.toApi()]);
    verify(() => loadProfileStream.execute(entity.id, filterCached: true)).called(1);
  });

  test('maps session stats changes and null while the record is missing', () async {
    final before = Faker().createProfileStatsReportEntity();
    final entity = SessionStatsChangeEntity(
      sessionId: 'session',
      before: before,
      after: before.copyWith(completedSessionsCount: 1),
      appliedAt: DateTime(2026, 1, 1),
    );
    when(() => statsChanges.watch('profile', 'session'))
        .thenAnswer((_) => Stream.fromIterable([null, entity]));

    expect(await api.watchSessionStatsChange('profile', 'session').toList(), [null, entity.toApi()]);
  });

  test('propagates use case errors', () async {
    final error = StateError('load failed');
    when(() => loadProfile.execute('profile', preferCache: false)).thenAnswer((_) async => throw error);

    await expectLater(api.getProfile('profile'), throwsA(same(error)));
  });

  test('module DI supplies the registered use cases to the public API', () async {
    final getIt = GetIt.I;
    getIt.registerProfileModuleDependencies();
    getIt.allowReassignment = true;
    getIt.registerSingleton<ProfileRepository>(MockProfileRepository());
    getIt.registerSingleton<StatsAuditRepository>(MockStatsAuditRepository());
    getIt.registerSingleton<SessionStatsChangeRepository>(MockSessionStatsChangeRepository());
    addTearDown(() async {
      await getIt.reset();
      getIt.allowReassignment = false;
    });

    final resolved = getIt<ProfilePublicApi>() as DefaultProfilePublicApi;

    expect(resolved.loadProfileUseCase, same(getIt<LoadProfileUseCase>()));
    expect(resolved.loadProfileStreamUseCase, same(getIt<LoadProfileStreamUseCase>()));
    expect(resolved.sessionStatsChangeRepository, same(getIt<SessionStatsChangeRepository>()));
  });
}
