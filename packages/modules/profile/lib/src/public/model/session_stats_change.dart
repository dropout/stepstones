import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile/src/public/model/profile_stats_report.dart';

part 'session_stats_change.freezed.dart';

/// Profile stats before and after one session was applied.
@freezed
sealed class SessionStatsChange with _$SessionStatsChange {
  const factory SessionStatsChange({
    required String sessionId,
    required ProfileStatsReport before,
    required ProfileStatsReport after,
    required DateTime appliedAt,
  }) = _SessionStatsChange;
}
