/// A bus subscriber that lives for the whole app run; started once at startup.
abstract interface class AppEventHandler {
  void start();

  Future<void> stop();
}
