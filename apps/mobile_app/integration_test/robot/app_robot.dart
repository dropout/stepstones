import 'dart:ui' show PlatformDispatcher;

import 'package:material_ui/material_ui.dart';

import 'package:firebase_provider/firebase_provider.dart';
import 'package:mobile_app/app.dart';
import 'package:mobile_app/bootstrap/init_result.dart';
import 'package:mobile_app/bootstrap/initializer.dart';
import 'package:mobile_app/bootstrap/support_configs.dart';


class AppRobot {

  /// Aims to reduce boilerplate code for initializing the 
  /// application in integration tests.
  static Future<Widget> runTestApp(FirebaseProvider firebaseProvider) async {
    // The app routes errors to Crashlytics; the test binding needs its own handlers back.
    final testErrorHandler = FlutterError.onError;
    final testPlatformErrorHandler = PlatformDispatcher.instance.onError;
    InitResult initResult = await Initializer().init(
      firebaseProvider,
      supportConfig: SupportConfigs.off,
    );
    FlutterError.onError = testErrorHandler;
    PlatformDispatcher.instance.onError = testPlatformErrorHandler;
    final app = App(initResult: initResult);
    runApp(app);
    return app;
  }

}