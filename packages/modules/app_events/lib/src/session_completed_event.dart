import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_completed_event.freezed.dart';

/// Published by practice modules when a session completes, only for signed-in users.
@freezed
sealed class SessionCompletedEvent
    with _$SessionCompletedEvent
    implements AppEvent {
  const factory SessionCompletedEvent({
    required String sessionId,
    required String profileId,
    required SessionType type,
    required DateTime startTime,
    required DateTime endTime,
    required Duration duration,
    @Default([]) List<String> completedChantIds,
    required DateTime timestamp,
  }) = _SessionCompletedEvent;
}
