import 'package:mobile_app/app.dart';
import 'package:firebase_provider/firebase_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mobile_app/bootstrap/init_result.dart';
import 'package:mobile_app/bootstrap/initializer.dart';
import 'package:mobile_app/bootstrap/support_configs.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase
  FirebaseProvider firebaseProvider =
    FirebaseProvider(persistenceEnabled: false);
  await firebaseProvider.initialize();
  await firebaseProvider.useEmulator();

  // Set system UI
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: []
  );

  // Bloc.observer = DebugPrintBlocObserver();

  InitResult initResult = await Initializer().init(
    firebaseProvider,
    supportConfig: SupportConfigs.off,
  );
  runApp(App(
    initResult: initResult,
  ));
}
