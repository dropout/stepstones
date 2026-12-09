import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'support_localizations_en.dart';
import 'support_localizations_hu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SupportLocalizations
/// returned by `SupportLocalizations.of(context)`.
///
/// Applications need to include `SupportLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/support_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SupportLocalizations.localizationsDelegates,
///   supportedLocales: SupportLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the SupportLocalizations.supportedLocales
/// property.
abstract class SupportLocalizations {
  SupportLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SupportLocalizations of(BuildContext context) {
    return Localizations.of<SupportLocalizations>(context, SupportLocalizations)!;
  }

  static const LocalizationsDelegate<SupportLocalizations> delegate = _SupportLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('hu')];

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support {appName}'**
  String supportTitle(String appName);

  /// No description provided for @supportBody1.
  ///
  /// In en, this message translates to:
  /// **'{appName} is free, with no ads. Your support helps pay for running costs and further development.'**
  String supportBody1(String appName);

  /// No description provided for @supportBody2.
  ///
  /// In en, this message translates to:
  /// **'Supporting is optional. Every feature stays the same, whether or not you do.'**
  String get supportBody2;

  /// No description provided for @supportStatusActive.
  ///
  /// In en, this message translates to:
  /// **'You\'re a monthly supporter. Thank you.'**
  String get supportStatusActive;

  /// No description provided for @supportStatusPast.
  ///
  /// In en, this message translates to:
  /// **'Thank you for supporting {appName}.'**
  String supportStatusPast(String appName);

  /// No description provided for @supportTipTitle.
  ///
  /// In en, this message translates to:
  /// **'One-time tip'**
  String get supportTipTitle;

  /// No description provided for @supportTipButton.
  ///
  /// In en, this message translates to:
  /// **'Send tip'**
  String get supportTipButton;

  /// No description provided for @supportMonthlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly support'**
  String get supportMonthlyTitle;

  /// No description provided for @supportMonthlyTerms.
  ///
  /// In en, this message translates to:
  /// **'{price} per month. Renews automatically until you cancel. You can cancel at any time in your store account settings.'**
  String supportMonthlyTerms(String price);

  /// No description provided for @supportMonthlyButton.
  ///
  /// In en, this message translates to:
  /// **'Support monthly'**
  String get supportMonthlyButton;

  /// No description provided for @supportManageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get supportManageSubscription;

  /// No description provided for @supportRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get supportRestorePurchases;

  /// No description provided for @supportTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get supportTermsOfUse;

  /// No description provided for @supportPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get supportPrivacyPolicy;

  /// No description provided for @supportUnavailableHeadline.
  ///
  /// In en, this message translates to:
  /// **'Support isn\'t available right now'**
  String get supportUnavailableHeadline;

  /// No description provided for @supportUnavailableText.
  ///
  /// In en, this message translates to:
  /// **'Check your connection, then try again.'**
  String get supportUnavailableText;

  /// No description provided for @supportTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get supportTryAgain;

  /// No description provided for @supportThanksHeadline.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get supportThanksHeadline;

  /// No description provided for @supportTipThanksText.
  ///
  /// In en, this message translates to:
  /// **'Your tip helps keep {appName} running.'**
  String supportTipThanksText(String appName);

  /// No description provided for @supportSubscribedText.
  ///
  /// In en, this message translates to:
  /// **'Your monthly support is active. You can cancel at any time in your store account settings.'**
  String get supportSubscribedText;

  /// No description provided for @supportPendingHeadline.
  ///
  /// In en, this message translates to:
  /// **'Payment pending'**
  String get supportPendingHeadline;

  /// No description provided for @supportPendingText.
  ///
  /// In en, this message translates to:
  /// **'Your purchase completes once it\'s approved.'**
  String get supportPendingText;

  /// No description provided for @supportNotAllowedHeadline.
  ///
  /// In en, this message translates to:
  /// **'Purchases are turned off'**
  String get supportNotAllowedHeadline;

  /// No description provided for @supportNotAllowedText.
  ///
  /// In en, this message translates to:
  /// **'Purchases aren\'t allowed on this device. You can change this in your device settings.'**
  String get supportNotAllowedText;

  /// No description provided for @supportRestoredHeadline.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored'**
  String get supportRestoredHeadline;

  /// No description provided for @supportRestoredText.
  ///
  /// In en, this message translates to:
  /// **'Your earlier support is linked to this account.'**
  String get supportRestoredText;

  /// No description provided for @supportNothingToRestoreHeadline.
  ///
  /// In en, this message translates to:
  /// **'Nothing to restore'**
  String get supportNothingToRestoreHeadline;

  /// No description provided for @supportNothingToRestoreText.
  ///
  /// In en, this message translates to:
  /// **'No earlier purchases were found for this store account.'**
  String get supportNothingToRestoreText;
}

class _SupportLocalizationsDelegate extends LocalizationsDelegate<SupportLocalizations> {
  const _SupportLocalizationsDelegate();

  @override
  Future<SupportLocalizations> load(Locale locale) {
    return SynchronousFuture<SupportLocalizations>(lookupSupportLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hu'].contains(locale.languageCode);

  @override
  bool shouldReload(_SupportLocalizationsDelegate old) => false;
}

SupportLocalizations lookupSupportLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return SupportLocalizationsEn();
    case 'hu':
      return SupportLocalizationsHu();
  }

  throw FlutterError(
    'SupportLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
