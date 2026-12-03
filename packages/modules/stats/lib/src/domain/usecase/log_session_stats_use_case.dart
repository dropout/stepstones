import 'package:stats/src/domain/entity/stats_session_entity.dart';
import 'package:stats/src/domain/repository/stats_repository.dart';

class LogSessionStatsUseCase({
  required final StatsRepository statsRepository,
}) {
  Future<void> execute(
    String profileId,
    StatsSessionEntity session, {
    required int consecutiveDaysCount,
  }) {
    return statsRepository.logSessionStats(
      profileId,
      session,
      consecutiveDaysCount,
    );
  }
}
