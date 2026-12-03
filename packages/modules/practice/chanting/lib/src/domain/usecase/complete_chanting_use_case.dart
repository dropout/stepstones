import 'package:chanting/src/domain/entity/chanting_state_entity.dart';
import 'package:chanting/src/domain/port/chanting_app_port.dart';
import 'package:core/core.dart';

typedef CompletedChantingSession = ({
  ChantingStateEntity state,
  String sessionId,
  DateTime startTime,
  DateTime endTime,
  Duration duration,
  List<String> completedChantIds,
  Object? publishError,
  StackTrace? publishStackTrace,
});

class CompleteChantingUseCase {
  final IdGeneratorService idGeneratorService;
  final ChantingAppPort chantingAppPort;

  const CompleteChantingUseCase({required this.idGeneratorService, required this.chantingAppPort});

  /// Completes the session with the chants finished so far, which is the whole playlist when it ran to the end.
  Future<CompletedChantingSession> execute(ChantingStateEntity state) async {
    final (:startTime, :endTime, :duration, :completedChantIds) = state.finishedChantsSession;
    final updatedState = state.copyWith(endTime: endTime);

    final sessionId = idGeneratorService.sessionId();
    // A failed auth read or publish must not stop the user from reaching the completion screen.
    Object? publishError;
    StackTrace? publishStackTrace;
    try {
      final auth = await chantingAppPort.getAuthSession();
      final userId = auth.userId;
      if (auth.isAuthenticated && userId != null) {
        await chantingAppPort.publishSessionCompleted(
          sessionId: sessionId,
          profileId: userId,
          startTime: startTime,
          endTime: endTime,
          duration: duration,
          completedChantIds: completedChantIds,
        );
      }
    } catch (e, st) {
      publishError = e;
      publishStackTrace = st;
    }
    return (
      state: updatedState,
      sessionId: sessionId,
      startTime: startTime,
      endTime: endTime,
      duration: duration,
      completedChantIds: completedChantIds,
      publishError: publishError,
      publishStackTrace: publishStackTrace,
    );
  }
}
