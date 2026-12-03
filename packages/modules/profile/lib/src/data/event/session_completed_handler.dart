import 'dart:async';

import 'package:clock/clock.dart';

import 'package:app_events/app_events.dart';
import 'package:core/core.dart';
import 'package:profile/src/data/mapper/profile_session_mapper.dart';
import 'package:profile/src/data/mapper/session_stats_change_mapper.dart';
import 'package:profile/src/domain/entity/profile_session_entity.dart';
import 'package:profile/src/domain/usecase/apply_session_to_profile_use_case.dart';
import 'package:profile/src/public/event/profile_stats_updated_event.dart';

/// Applies completed sessions to the profile stats and announces the result.
class SessionCompletedHandler({
  required final AppEventBus eventBus,
  required final ApplySessionToProfileUseCase applySessionToProfileUseCase,
  required final CrashlyticsService crashlyticsService,
  DateTime Function()? now,
}) implements AppEventHandler {

  final DateTime Function() _now = now ?? clock.now;
  StreamSubscription<void>? _subscription;

  @override
  void start() {
    if (_subscription != null) return;
    // asyncMap handles one event at a time, so quick completions can't race on the profile.
    _subscription = eventBus.on<SessionCompletedEvent>().asyncMap(_handle).listen((_) {});
  }

  @override
  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  Future<void> _handle(SessionCompletedEvent event) async {
    try {
      final session = ProfileSessionEntity(
        id: event.sessionId,
        type: switch (event.type) {
          SessionType.timer => ProfileSessionEntityType.sitting,
          SessionType.chanting => ProfileSessionEntityType.chanting,
        },
        startTime: event.startTime,
        endTime: event.endTime,
        duration: event.duration,
      );
      final change = await applySessionToProfileUseCase.execute(event.profileId, session);
      if (change == null) return;
      eventBus.publish(
        ProfileStatsUpdatedEvent(
          profileId: event.profileId,
          session: session.toApi(),
          change: change.toApi(),
          timestamp: _now(),
        ),
      );
    } catch (e, stackTrace) {
      crashlyticsService.recordError(
        exception: e,
        stackTrace: stackTrace,
        reason: 'Failed to apply session ${event.sessionId} to the profile',
      );
    }
  }
}
