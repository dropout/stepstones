import 'package:profile/profile.dart';
import 'package:stats/src/domain/entity/stats_session_entity.dart';

extension ProfileSessionToStatsMapper on ProfileSession {
  StatsSessionEntity toStatsSession() {
    return StatsSessionEntity(
      id: id,
      type: switch (type) {
        ProfileSessionType.sitting => StatsSessionEntityType.sitting,
        ProfileSessionType.chanting => StatsSessionEntityType.chanting,
      },
      startTime: startTime,
      endTime: endTime,
      duration: duration,
    );
  }
}
