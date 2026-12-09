import 'package:support/support.dart';

/// RevenueCat public SDK keys per flavor; these keys are meant to ship in the app.
///
/// An empty key keeps support purchases off for that flavor and platform.
abstract final class SupportConfigs {
  /// Dev runs against emulators and tests run without a store.
  static const off = SupportConfig(appleApiKey: '', googleApiKey: '');

  static const staging = SupportConfig(appleApiKey: '', googleApiKey: '');

  static const prod = SupportConfig(appleApiKey: '', googleApiKey: '');
}
