import 'package:firebase_provider/firebase_provider.dart';
import 'package:flutter/foundation.dart';

import 'package:core/src/service/crashlytics_service.dart';


class FirebaseCrashlyticsService implements CrashlyticsService {

  final FirebaseCrashlytics _crashlytics;

  FirebaseCrashlyticsService(FirebaseCrashlytics crashlytics) :
        _crashlytics = crashlytics;

  @override
  void recordError({
    required dynamic exception,
    StackTrace? stackTrace,
    String? reason,
    bool fatal = false,
  }) {
    _crashlytics.recordError(
      exception,
      stackTrace,
      reason: reason,
      fatal: fatal,
    );
  }

  @override
  void recordFlutterError(FlutterErrorDetails details, {bool fatal = false}) {
    _crashlytics.recordFlutterError(details, fatal: fatal);
  }

  @override
  void log(String message) {
    _crashlytics.log(message);
  }

  @override
  void setUserId(String userId) {
    _crashlytics.setUserIdentifier(userId);
  }

}
