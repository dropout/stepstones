// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'donate_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DonateLocalizationsEn extends DonateLocalizations {
  DonateLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get donate => 'Donate';

  @override
  String donatePromptTitle(String appName) {
    return 'Support $appName';
  }

  @override
  String donateBody1(String appName) {
    return '$appName is free, with no ads. Donations help pay for running costs and further development.';
  }

  @override
  String get donateBody2 => 'Giving is optional. Every feature stays the same, whether or not you donate.';

  @override
  String get donateCustomAmount => 'Other amount';

  @override
  String get donateCustomAmountTitle => 'Enter an amount';

  @override
  String get donatePaymentUnavailable => 'Donations aren\'t available yet. Thanks for thinking of it.';
}
