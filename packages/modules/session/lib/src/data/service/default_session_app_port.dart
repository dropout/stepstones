import 'package:core/core.dart';
import 'package:session/src/domain/port/session_app_port.dart';


class DefaultSessionAppPort implements SessionAppPort {
  final MindfulMinutesService mindfulMinutesService;

  const DefaultSessionAppPort({required this.mindfulMinutesService});

  @override
  Future<bool> isMindfulMinutesAuthorized() async =>
      (await mindfulMinutesService.getAuthorizationStatus()) == .authorized;

  @override
  Future<void> logMindfulMinutes(DateTime startTime, DateTime endTime) async =>
      mindfulMinutesService.logMindfulMinutes(startTime, endTime);
}
