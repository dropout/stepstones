import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// A mixin that provides a logger instance with class name prefix
/// to any class that uses it.
/// Try to avoid using this mixin with Widgets and performance critical classes
/// so that it's doesn't get recreated very often.
mixin LoggerMixin {
  late final _logger = Logger(
    level: _minimumLevel,
    printer: PrefixPrinter(
      PrettyPrinter(
        colors: false,
        methodCount: 0,
        excludeBox: {
          Level.trace: true,
        },
      ),
      trace: '[${runtimeType.toString()}]',
    ),
  );

  Logger get logger => _logger;
}

/// Keeps `flutter test` output small; `TEST_LOGS=true` (env or dart-define) restores trace logs.
final Level? _minimumLevel = _isQuietTestRun() ? Level.warning : null;

bool _isQuietTestRun() {
  if (kIsWeb || !Platform.environment.containsKey('FLUTTER_TEST')) return false;
  const testLogsDefine = bool.fromEnvironment('TEST_LOGS');
  return !testLogsDefine && Platform.environment['TEST_LOGS'] != 'true';
}
