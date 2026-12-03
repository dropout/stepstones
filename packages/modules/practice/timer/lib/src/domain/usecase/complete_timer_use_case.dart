import 'package:clock/clock.dart';
import 'package:core/core.dart';
import 'package:timer/src/domain/port/timer_app_port.dart';
import 'package:timer/src/domain/entity/timer_session_entity.dart';
import 'package:timer/src/domain/entity/timer_state_entity.dart';
import 'package:timer/src/domain/service/timer_audio_service.dart';

typedef CompleteTimerUseCaseResult = ({
  TimerSessionEntity session,
  TimerStateEntity timerState,
  Object? publishError,
  StackTrace? publishStackTrace,
});

/// A use case that handles the completion of a timer session.
class CompleteTimerUseCase({
  /// The service responsible for managing audio playback during the timer session.
  required final TimerAudioService timerAudioService,
  
  /// The scheduler responsible for managing timer events during the session.
  required final TimerEventScheduler eventScheduler,

  /// The service responsible for generating unique identifiers for sessions.
  required final IdGeneratorService idGeneratorService,

  /// Used to read the auth session and publish the completed session.
  required final TimerAppPort timerAppPort
}) with LoggerMixin {

  Future<CompleteTimerUseCaseResult> execute(TimerStateEntity state, Duration elapsedTime) async {
    // Play ending sound
    // Only stop 'background' player after the ending sound is played,
    // to ensure the ending sound is not cut off while in background,
    // so that the 'audio' player
    // can keep playing until the ending sound without being cut off.
    final r = timerAudioService.playSound(state.timerSettings.endingSound);
    r.then((_) => timerAudioService.stop());

    // Stop the event scheduler
    eventScheduler.stop();

    // Assemble the session data to be saved
    TimerSessionEntity session = TimerSessionEntity(
      id: idGeneratorService.sessionId(),
      type: .sitting,
      startTime: state.startTime ?? DateTime.now().subtract(state.elapsedTime),
      endTime: state.endTime ?? DateTime.now(),
      duration: state.elapsedTime,
    );

    // A failed publish must not lose the session the user is about to see.
    Object? publishError;
    StackTrace? publishStackTrace;
    try {
      final authSession = await timerAppPort.getAuthSession();
      final userId = authSession.userId;
      if (authSession.isAuthenticated && userId != null) {
        await timerAppPort.publishSessionCompleted(
          sessionId: session.id,
          profileId: userId,
          startTime: session.startTime,
          endTime: session.endTime,
          duration: session.duration,
        );
      }
    } catch (e, stack) {
      publishError = e;
      publishStackTrace = stack;
    }

    logger.t('Timer session completed - ${clock.now()}');
    return (
      session: session,
      publishError: publishError,
      publishStackTrace: publishStackTrace,
      timerState: state.copyWith(
        timerStatus: .completed,
        timerStage: .timer,
        endTime: clock.now(),
      ),
    );
  }
}
