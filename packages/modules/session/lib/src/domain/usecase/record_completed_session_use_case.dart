import 'package:core/core.dart';

import '../entity/session_entity.dart';
import '../port/session_app_port.dart';
import '../repository/session_repository.dart';

/// Persists a completed session, then logs it to Mindful Minutes if authorized.
class RecordCompletedSessionUseCase({
  required final SessionRepository sessionRepository,
  required final SessionAppPort sessionAppPort,
}) with LoggerMixin {
  Future<void> execute(String profileId, SessionEntity session) async {

    // Persist the completed session in the repository.
    await sessionRepository.create(profileId, session);

    // Check if Mindful Minutes is authorized before logging the session.
    final isMindfulMinutesAuthorized = await sessionAppPort.isMindfulMinutesAuthorized();
    if (!isMindfulMinutesAuthorized) {
      logger.t('Mindful Minutes is not authorized');
      return;
    }
    
    // Log the session to Mindful Minutes.
    await sessionAppPort.logMindfulMinutes(session.startTime, session.endTime);
  }
}
