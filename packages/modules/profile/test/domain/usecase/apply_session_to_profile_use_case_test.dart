import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/domain/entity/profile_entity.dart';
import 'package:profile/src/domain/entity/profile_session_entity.dart';
import 'package:profile/src/domain/entity/profile_settings_entity.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';
import 'package:profile/src/domain/usecase/apply_session_to_profile_use_case.dart';

import '../../profile_mock_definitions.dart';

void main() {
  late MockSessionStatsChangeRepository repository;
  late MockProfileStatsUpdater statsUpdater;
  late MockStatsAuditService auditService;
  late ApplySessionToProfileUseCase useCase;

  final session = ProfileSessionEntity(
    id: 'session-1',
    type: ProfileSessionEntityType.sitting,
    startTime: DateTime(2026, 1, 10, 7),
    endTime: DateTime(2026, 1, 10, 7, 20),
    duration: const Duration(minutes: 20),
  );

  late ProfileEntity original;
  late ProfileEntity updated;

  setUpAll(() {
    registerFallbackValue(Faker().createProfileEntity());
  });

  setUp(() {
    repository = MockSessionStatsChangeRepository();
    statsUpdater = MockProfileStatsUpdater();
    auditService = MockStatsAuditService();
    useCase = ApplySessionToProfileUseCase(
      sessionStatsChangeRepository: repository,
      profileStatsReportUpdaterService: statsUpdater,
      statsAuditService: auditService,
    );
    original = Faker().createProfileEntity();
    updated = original.copyWith(
      statsReport: original.statsReport.copyWith(completedSessionsCount: 1),
    );
    when(() => statsUpdater.updateProfileStatsWithSession(original, session)).thenReturn(updated);
    when(
      () => auditService.recordSession(
        original: any(named: 'original'),
        updated: any(named: 'updated'),
        sessionStart: any(named: 'sessionStart'),
        usedCache: any(named: 'usedCache'),
      ),
    ).thenAnswer((_) async {});
  });

  test('applied: returns the change and audits original vs updated', () async {
    final change = SessionStatsChangeEntity(
      sessionId: session.id,
      before: original.statsReport,
      after: updated.statsReport,
      appliedAt: DateTime(2026, 1, 10, 8),
    );
    when(() => repository.applySession(original.id, session.id, any())).thenAnswer((invocation) async {
      final apply = invocation.positionalArguments[2] as ProfileEntity? Function(ProfileEntity);
      expect(apply(original), updated);
      return change;
    });

    final result = await useCase.execute(original.id, session);

    expect(result, change);
    verify(
      () => auditService.recordSession(
        original: original,
        updated: updated,
        sessionStart: session.startTime,
        usedCache: true,
      ),
    ).called(1);
  });

  test('stats disabled: apply writes nothing and nothing is audited', () async {
    final disabled = original.copyWith(settings: const ProfileSettingsEntity(statsEnabled: false));
    when(() => repository.applySession(disabled.id, session.id, any())).thenAnswer((invocation) async {
      final apply = invocation.positionalArguments[2] as ProfileEntity? Function(ProfileEntity);
      // The repository writes nothing and returns null when apply returns null.
      return apply(disabled) == null ? null : throw StateError('should not apply');
    });

    expect(await useCase.execute(disabled.id, session), isNull);

    verifyZeroInteractions(statsUpdater);
    verifyZeroInteractions(auditService);
  });

  test('skipped: returns null and does not audit', () async {
    when(() => repository.applySession(original.id, session.id, any())).thenAnswer((_) async => null);

    expect(await useCase.execute(original.id, session), isNull);

    verifyZeroInteractions(auditService);
    verifyZeroInteractions(statsUpdater);
  });

  test('propagates repository errors without auditing', () async {
    final error = StateError('cache miss');
    when(() => repository.applySession(original.id, session.id, any())).thenThrow(error);

    await expectLater(useCase.execute(original.id, session), throwsA(same(error)));
    verifyZeroInteractions(auditService);
  });
}
