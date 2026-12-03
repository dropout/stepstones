/// Capabilities the session module needs from outside.
abstract interface class SessionAppPort {
  /// Checks if the Mindful Minutes service is authorized.
  Future<bool> isMindfulMinutesAuthorized();

  /// Logs a completed session to the Mindful Minutes service.
  Future<void> logMindfulMinutes(DateTime startTime, DateTime endTime);
}
