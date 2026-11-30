// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'auth_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AuthLocalizationsHu extends AuthLocalizations {
  AuthLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get loginHeadline1 => 'Ki';

  @override
  String get loginHeadline2 => 'vagy';

  @override
  String get loginHeadline3 => 'te?';

  @override
  String get loginSigninGoogle => 'Bejelentkezés Google-lal';

  @override
  String get loginSigninApple => 'Bejelentkezés Apple-lel';

  @override
  String get loginSigninEmailPassword => 'Bejelentkezés e-maillel';

  @override
  String get loginSigninEmailPasswordScreenTitle => 'Bejelentkezés e-maillel';

  @override
  String get loginSigninEmailInputLabel => 'E-mail';

  @override
  String get loginSigninPasswordInputLabel => 'Jelszó';

  @override
  String get loginSigninEmailPasswordButtonText => 'Bejelentkezés';

  @override
  String get loginSignupBenefitsTitle => 'Bejelentkezés után:';

  @override
  String get loginSignupBenefitChanting => '- Használhatod az énekkönyvtárat';

  @override
  String get loginSignupBenefitStats => '- Követheted a gyakorlásod alakulását';

  @override
  String get loginSignupBenefitPresence => '- Támogatást találhatsz a közös gyakorlásban';

  @override
  String get loginLegalPart1 => 'A bejelentkezéssel elfogadod a\n';

  @override
  String get loginLegalPart2 => 'Felhasználási feltételeket';

  @override
  String get loginLegalPart3 => ' és az ';

  @override
  String get loginLegalPart4 => 'Adatvédelmi nyilatkozatot';

  @override
  String get loginGoToProfile => 'Ugrás a profilodra';

  @override
  String get loginCreateAccountButtonText => 'Fiók létrehozása';
}
