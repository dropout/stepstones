import 'package:profile/src/data/mapper/profile_stats_report_mapper.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';
import 'package:profile/src/public/model/session_stats_change.dart';

extension SessionStatsChangeEntityMapper on SessionStatsChangeEntity {
  SessionStatsChange toApi() => SessionStatsChange(
    sessionId: sessionId,
    before: before.toApi(),
    after: after.toApi(),
    appliedAt: appliedAt,
  );
}

extension SessionStatsChangeMapper on SessionStatsChange {
  SessionStatsChangeEntity toDomain() => SessionStatsChangeEntity(
    sessionId: sessionId,
    before: before.toDomain(),
    after: after.toDomain(),
    appliedAt: appliedAt,
  );
}
