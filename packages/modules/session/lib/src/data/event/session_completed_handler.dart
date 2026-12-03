import 'dart:async';

import 'package:app_events/app_events.dart';
import 'package:core/core.dart';

import '../../domain/entity/session_entity.dart';
import '../../domain/usecase/record_completed_session_use_case.dart';

/// Records completed sessions announced on the bus.
class SessionCompletedHandler({
  required final AppEventBus eventBus,
  required final RecordCompletedSessionUseCase recordCompletedSessionUseCase,
  required final CrashlyticsService crashlyticsService,
}) implements AppEventHandler {

  StreamSubscription<void>? _subscription;

  @override
  void start() {
    if (_subscription != null) return;
    _subscription = eventBus.on<SessionCompletedEvent>().asyncMap(_handle).listen((_) {});
  }

  @override
  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  Future<void> _handle(SessionCompletedEvent event) async {
    try {
      await recordCompletedSessionUseCase.execute(
        event.profileId,
        SessionEntity(
          id: event.sessionId,
          type: switch (event.type) {
            SessionType.timer => SessionEntityType.timer,
            SessionType.chanting => SessionEntityType.chanting,
          },
          startTime: event.startTime,
          endTime: event.endTime,
          duration: event.duration,
          completedChantIds: event.completedChantIds,
        ),
      );
    } catch (e, stackTrace) {
      crashlyticsService.recordError(
        exception: e,
        stackTrace: stackTrace,
        reason: 'Failed to record session ${event.sessionId}',
      );
    }
  }
}
