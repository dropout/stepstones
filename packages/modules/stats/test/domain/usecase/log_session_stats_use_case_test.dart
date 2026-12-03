import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stats/src/domain/entity/stats_session_entity.dart';
import 'package:stats/src/domain/usecase/log_session_stats_use_case.dart';

import '../../stats_mock_definitions.dart';

void main() {
  late MockStatisticsRepository statsRepository;
  late LogSessionStatsUseCase useCase;

  final session = StatsSessionEntity(
    id: 'session-1',
    type: StatsSessionEntityType.sitting,
    startTime: DateTime(2026, 1, 10, 7),
    endTime: DateTime(2026, 1, 10, 7, 20),
    duration: const Duration(minutes: 20),
  );

  setUp(() {
    statsRepository = MockStatisticsRepository();
    useCase = LogSessionStatsUseCase(statsRepository: statsRepository);
  });

  group('LogSessionStatsUseCase.execute', () {
    test('logs the session with the given consecutive days', () async {
      when(
        () => statsRepository.logSessionStats('profile-1', session, 5),
      ).thenAnswer((_) async {});

      await useCase.execute('profile-1', session, consecutiveDaysCount: 5);

      verify(
        () => statsRepository.logSessionStats('profile-1', session, 5),
      ).called(1);
    });

    test('forwards repository errors', () {
      final error = Exception('write failed');
      when(
        () => statsRepository.logSessionStats('profile-1', session, 5),
      ).thenThrow(error);

      expect(
        () => useCase.execute('profile-1', session, consecutiveDaysCount: 5),
        throwsA(same(error)),
      );
    });
  });
}
