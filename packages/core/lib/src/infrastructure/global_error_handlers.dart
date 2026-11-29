import 'package:flutter/foundation.dart';

import 'package:core/src/service/crashlytics_service.dart';

/// Reports every error nothing else caught to [crashlytics] as fatal.
///
/// Call once from the app bootstrap after [CrashlyticsService] is registered.
void installGlobalErrorHandlers(CrashlyticsService crashlytics) {
  FlutterError.onError = (details) => crashlytics.recordFlutterError(details, fatal: true);

  // Async errors outside framework callbacks, e.g. thrown in cubits, never reach FlutterError.onError.
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    crashlytics.recordError(exception: error, stackTrace: stackTrace, fatal: true);
    return true;
  };
}
