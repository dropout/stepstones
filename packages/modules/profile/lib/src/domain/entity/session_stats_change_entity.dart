import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile/src/domain/entity/profile_stats_report_entity.dart';

part 'session_stats_change_entity.freezed.dart';

/// Stats of a profile before and after one session was applied to it.
@freezed
sealed class SessionStatsChangeEntity with _$SessionStatsChangeEntity {
  const factory SessionStatsChangeEntity({
    required String sessionId,
    required ProfileStatsReportEntity before,
    required ProfileStatsReportEntity after,
    required DateTime appliedAt,
  }) = _SessionStatsChangeEntity;
}
