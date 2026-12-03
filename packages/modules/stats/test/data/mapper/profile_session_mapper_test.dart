import 'package:flutter_test/flutter_test.dart';
import 'package:profile/profile.dart';
import 'package:stats/src/data/mapper/profile_session_mapper.dart';
import 'package:stats/src/domain/entity/stats_session_entity.dart';

void main() {
  group('ProfileSessionToStatsMapper.toStatsSession', () {
    for (final (from, to) in [
      (ProfileSessionType.sitting, StatsSessionEntityType.sitting),
      (ProfileSessionType.chanting, StatsSessionEntityType.chanting),
    ]) {
      test('maps $from keeping the session id and times', () {
        final session = ProfileSession(
          id: 'session-1',
          type: from,
          startTime: DateTime(2026, 1, 10, 7),
          endTime: DateTime(2026, 1, 10, 7, 20),
          duration: const Duration(minutes: 20),
        );

        expect(
          session.toStatsSession(),
          StatsSessionEntity(
            id: 'session-1',
            type: to,
            startTime: DateTime(2026, 1, 10, 7),
            endTime: DateTime(2026, 1, 10, 7, 20),
            duration: const Duration(minutes: 20),
          ),
        );
      });
    }
  });
}
