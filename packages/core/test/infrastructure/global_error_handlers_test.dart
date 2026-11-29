import 'dart:ui';

import 'package:core/src/infrastructure/global_error_handlers.dart';
import 'package:core/src/testing/mock_definitions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  late MockCrashlyticsService crashlytics;
  late FlutterExceptionHandler? originalFlutterHandler;
  late ErrorCallback? originalPlatformHandler;

  setUp(() {
    crashlytics = MockCrashlyticsService();
    originalFlutterHandler = FlutterError.onError;
    originalPlatformHandler = PlatformDispatcher.instance.onError;
    installGlobalErrorHandlers(crashlytics);
  });

  // The test binding fails the test if its handlers are left replaced.
  tearDown(() {
    FlutterError.onError = originalFlutterHandler;
    PlatformDispatcher.instance.onError = originalPlatformHandler;
  });

  test('records framework errors as fatal', () {
    final details = FlutterErrorDetails(exception: Exception('layout'));

    FlutterError.onError!(details);

    verify(() => crashlytics.recordFlutterError(details, fatal: true)).called(1);
  });

  test('records uncaught async errors as fatal and marks them handled', () {
    final error = StateError('bug');
    final stackTrace = StackTrace.current;

    final handled = PlatformDispatcher.instance.onError!(error, stackTrace);

    expect(handled, isTrue);
    verify(() => crashlytics.recordError(exception: error, stackTrace: stackTrace, fatal: true)).called(1);
  });
}
