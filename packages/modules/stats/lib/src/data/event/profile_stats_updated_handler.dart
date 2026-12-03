import 'dart:async';

import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:stats/src/data/mapper/profile_session_mapper.dart';
import 'package:stats/src/domain/usecase/log_session_stats_use_case.dart';

/// Logs session stats once profile has applied the session, so the streak is already updated.
class ProfileStatsUpdatedHandler({
  required final AppEventBus eventBus,
  required final LogSessionStatsUseCase logSessionStatsUseCase,
  required final CrashlyticsService crashlyticsService,
}) implements AppEventHandler {

  StreamSubscription<void>? _subscription;

  @override
  void start() {
    _subscription ??= eventBus.on<ProfileStatsUpdatedEvent>().asyncMap(_handle).listen((_) {});
  }

  Future<void> _handle(ProfileStatsUpdatedEvent event) async {
    try {
      await logSessionStatsUseCase.execute(
        event.profileId,
        event.session.toStatsSession(),
        consecutiveDaysCount: event.change.after.consecutiveDays.current,
      );
    } catch (e, stack) {
      crashlyticsService.recordError(
        exception: e,
        stackTrace: stack,
        reason: 'Failed to log session stats',
      );
    }
  }

  @override
  Future<void> stop() async {
    final subscription = _subscription;
    _subscription = null;
    await subscription?.cancel();
  }
}
