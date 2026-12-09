// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'support_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class SupportLocalizationsHu extends SupportLocalizations {
  SupportLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String supportTitle(String appName) {
    return 'Támogatás';
  }

  @override
  String supportBody1(String appName) {
    return 'A használat ingyenes és reklámmentes. A támogatásod a működési költségeket és a további fejlesztést segíti.';
  }

  @override
  String get supportBody2 =>
      'A támogatás nem kötelező. Minden funkció ugyanúgy elérhető marad, akár támogatsz, akár nem.';

  @override
  String get supportStatusActive => 'Havi támogató vagy. Köszönjük.';

  @override
  String supportStatusPast(String appName) {
    return 'Köszönjük, hogy támogattad a(z) $appName alkalmazást.';
  }

  @override
  String get supportTipTitle => 'Egyszeri támogatás';

  @override
  String get supportTipButton => 'Támogatás küldése';

  @override
  String get supportMonthlyTitle => 'Havi támogatás';

  @override
  String supportMonthlyTerms(String price) {
    return 'Havonta $price. Automatikusan megújul, amíg le nem mondod. Bármikor lemondhatod az áruházfiókod beállításaiban.';
  }

  @override
  String get supportMonthlyButton => 'Havi támogatás';

  @override
  String get supportManageSubscription => 'Előfizetés kezelése';

  @override
  String get supportRestorePurchases => 'Vásárlások visszaállítása';

  @override
  String get supportTermsOfUse => 'Felhasználási feltételek';

  @override
  String get supportPrivacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get supportUnavailableHeadline => 'A támogatás most nem érhető el';

  @override
  String get supportUnavailableText => 'Ellenőrizd a kapcsolatot, majd próbáld újra.';

  @override
  String get supportTryAgain => 'Újrapróbálás';

  @override
  String get supportThanksHeadline => 'Köszönjük';

  @override
  String supportTipThanksText(String appName) {
    return 'A támogatásod segít a(z) $appName működtetésében.';
  }

  @override
  String get supportSubscribedText => 'A havi támogatásod aktív. Bármikor lemondhatod az áruházfiókod beállításaiban.';

  @override
  String get supportPendingHeadline => 'Fizetés folyamatban';

  @override
  String get supportPendingText => 'A vásárlás a jóváhagyás után teljesül.';

  @override
  String get supportNotAllowedHeadline => 'A vásárlás ki van kapcsolva';

  @override
  String get supportNotAllowedText =>
      'Ezen az eszközön nem engedélyezett a vásárlás. Ezt az eszköz beállításaiban módosíthatod.';

  @override
  String get supportRestoredHeadline => 'Vásárlások visszaállítva';

  @override
  String get supportRestoredText => 'A korábbi támogatásod ehhez a fiókhoz kapcsolódik.';

  @override
  String get supportNothingToRestoreHeadline => 'Nincs mit visszaállítani';

  @override
  String get supportNothingToRestoreText => 'Ehhez az áruházfiókhoz nem található korábbi vásárlás.';
}
