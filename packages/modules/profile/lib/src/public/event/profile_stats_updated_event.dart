import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile/src/public/model/profile_session.dart';
import 'package:profile/src/public/model/session_stats_change.dart';

part 'profile_stats_updated_event.freezed.dart';

/// Published once a session has been applied to the profile stats; never for skipped duplicates.
@freezed
sealed class ProfileStatsUpdatedEvent with _$ProfileStatsUpdatedEvent implements AppEvent {
  const factory ProfileStatsUpdatedEvent({
    required String profileId,
    required ProfileSession session,
    required SessionStatsChange change,
    required DateTime timestamp,
  }) = _ProfileStatsUpdatedEvent;
}
