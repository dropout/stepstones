// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'support_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SupportLocalizationsEn extends SupportLocalizations {
  SupportLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String supportTitle(String appName) {
    return 'Support $appName';
  }

  @override
  String supportBody1(String appName) {
    return '$appName is free, with no ads. Your support helps pay for running costs and further development.';
  }

  @override
  String get supportBody2 => 'Supporting is optional. Every feature stays the same, whether or not you do.';

  @override
  String get supportStatusActive => 'You\'re a monthly supporter. Thank you.';

  @override
  String supportStatusPast(String appName) {
    return 'Thank you for supporting $appName.';
  }

  @override
  String get supportTipTitle => 'One-time tip';

  @override
  String get supportTipButton => 'Send tip';

  @override
  String get supportMonthlyTitle => 'Monthly support';

  @override
  String supportMonthlyTerms(String price) {
    return '$price per month. Renews automatically until you cancel. You can cancel at any time in your store account settings.';
  }

  @override
  String get supportMonthlyButton => 'Support monthly';

  @override
  String get supportManageSubscription => 'Manage subscription';

  @override
  String get supportRestorePurchases => 'Restore purchases';

  @override
  String get supportTermsOfUse => 'Terms of use';

  @override
  String get supportPrivacyPolicy => 'Privacy policy';

  @override
  String get supportUnavailableHeadline => 'Support isn\'t available right now';

  @override
  String get supportUnavailableText => 'Check your connection, then try again.';

  @override
  String get supportTryAgain => 'Try again';

  @override
  String get supportThanksHeadline => 'Thank you';

  @override
  String supportTipThanksText(String appName) {
    return 'Your tip helps keep $appName running.';
  }

  @override
  String get supportSubscribedText =>
      'Your monthly support is active. You can cancel at any time in your store account settings.';

  @override
  String get supportPendingHeadline => 'Payment pending';

  @override
  String get supportPendingText => 'Your purchase completes once it\'s approved.';

  @override
  String get supportNotAllowedHeadline => 'Purchases are turned off';

  @override
  String get supportNotAllowedText =>
      'Purchases aren\'t allowed on this device. You can change this in your device settings.';

  @override
  String get supportRestoredHeadline => 'Purchases restored';

  @override
  String get supportRestoredText => 'Your earlier support is linked to this account.';

  @override
  String get supportNothingToRestoreHeadline => 'Nothing to restore';

  @override
  String get supportNothingToRestoreText => 'No earlier purchases were found for this store account.';
}
