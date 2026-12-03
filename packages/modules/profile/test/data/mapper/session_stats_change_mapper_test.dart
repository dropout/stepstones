import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/data/mapper/profile_stats_report_mapper.dart';
import 'package:profile/src/data/mapper/session_stats_change_mapper.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';

void main() {
  test('entity -> public model -> entity round trip', () {
    final before = Faker().createProfileStatsReportEntity(consecutiveDays: 2, milestoneDays: 1);
    final entity = SessionStatsChangeEntity(
      sessionId: 'session-1',
      before: before,
      after: before.copyWith(completedSessionsCount: before.completedSessionsCount + 1),
      appliedAt: DateTime(2026, 3, 1, 9),
    );

    final api = entity.toApi();

    expect(api.sessionId, 'session-1');
    expect(api.before.consecutiveDays.current, before.consecutiveDays.current);
    expect(api.after.completedSessionsCount, entity.after.completedSessionsCount);
    expect(api.appliedAt, entity.appliedAt);
    expect(api.toDomain(), entity);
  });

  test('consecutiveDaysProgressCheck compares streaks of the reports', () {
    final before = Faker().createProfileStatsReportEntity(consecutiveDays: 2);
    final after = Faker().createProfileStatsReportEntity(consecutiveDays: 3);

    expect(after.consecutiveDaysProgressCheck(before), isTrue);
    expect(before.consecutiveDaysProgressCheck(after), isFalse);
    expect(after.toApi().consecutiveDaysProgressCheck(before.toApi()), isTrue);
  });
}
