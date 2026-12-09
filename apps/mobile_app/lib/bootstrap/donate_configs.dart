import 'package:donate/donate.dart';

/// RevenueCat public SDK keys per flavor; these keys are meant to ship in the app.
///
/// An empty key keeps support purchases off for that flavor and platform.
abstract final class DonateConfigs {
  /// Dev runs against emulators and tests run without a store.
  static const off = DonateConfig(appleApiKey: '', googleApiKey: '');

  static const staging = DonateConfig(appleApiKey: '', googleApiKey: '');

  static const prod = DonateConfig(appleApiKey: '', googleApiKey: '');
}
