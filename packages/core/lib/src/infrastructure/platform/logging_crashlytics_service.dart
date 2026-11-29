import 'package:flutter/foundation.dart';

import 'package:core/src/service/crashlytics_service.dart';
import 'package:core/src/util/logger_mixin.dart';


class LoggingCrashlyticsService with LoggerMixin implements CrashlyticsService {

  @override
  void recordError({
    required dynamic exception,
    StackTrace? stackTrace,
    String? reason,
    bool fatal = false,
  }) {
    if (fatal) {
      logger.f(reason, error: exception, stackTrace: stackTrace);
    } else {
      logger.e(reason, error: exception, stackTrace: stackTrace);
    }
  }

  @override
  void recordFlutterError(FlutterErrorDetails details, {bool fatal = false}) {
    FlutterError.presentError(details);
  }

  @override
  void log(String message) {
    logger.w(message);
  }

  @override
  void setUserId(String userId) {
    logger.t('Setting crashlytics userid: $userId');
  }

}
