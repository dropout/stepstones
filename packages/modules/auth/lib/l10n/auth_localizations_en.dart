// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'auth_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AuthLocalizationsEn extends AuthLocalizations {
  AuthLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginHeadline1 => 'Who';

  @override
  String get loginHeadline2 => 'are';

  @override
  String get loginHeadline3 => 'you?';

  @override
  String get loginSigninGoogle => 'Sign in with Google';

  @override
  String get loginSigninApple => 'Sign in with Apple';

  @override
  String get loginSigninEmailPassword => 'Sign in with email';

  @override
  String get loginSigninEmailPasswordScreenTitle => 'Sign in with email';

  @override
  String get loginSigninEmailInputLabel => 'Email';

  @override
  String get loginSigninPasswordInputLabel => 'Password';

  @override
  String get loginSigninEmailPasswordButtonText => 'Sign in';

  @override
  String get loginSignupBenefitsTitle => 'Sign in and you can:';

  @override
  String get loginSignupBenefitChanting => '- Use the chanting library';

  @override
  String get loginSignupBenefitStats => '- Follow your practice over time';

  @override
  String get loginSignupBenefitPresence => '- Find support in practicing together';

  @override
  String get loginLegalPart1 => 'By signing in, you accept the\n';

  @override
  String get loginLegalPart2 => 'Terms of use';

  @override
  String get loginLegalPart3 => ' and the ';

  @override
  String get loginLegalPart4 => 'Privacy statement';

  @override
  String get loginGoToProfile => 'Go to your profile';

  @override
  String get loginCreateAccountButtonText => 'Create account';
}
