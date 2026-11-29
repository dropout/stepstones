import 'package:flutter/foundation.dart';

abstract interface class CrashlyticsService {

  /// Set [fatal] for errors nothing caught, so Crashlytics reports them as crashes.
  void recordError({
    required dynamic exception,
    StackTrace? stackTrace,
    String? reason,
    bool fatal = false,
  });

  /// Records an error caught by the Flutter framework, keeping its diagnostic context.
  void recordFlutterError(FlutterErrorDetails details, {bool fatal = false});

  /// Logs a non-fatal message to Crashlytics.
  void log(String message);

  /// Sets the user ID for Crashlytics reports.
  void setUserId(String userId);

}
