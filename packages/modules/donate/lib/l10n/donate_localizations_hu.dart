// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'donate_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class DonateLocalizationsHu extends DonateLocalizations {
  DonateLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get donate => 'Adományozás';

  @override
  String donatePromptTitle(String appName) {
    return '$appName támogatása';
  }

  @override
  String donateBody1(String appName) {
    return 'A $appName ingyenes és reklámmentes. Az adományok a működési költségeket és a további fejlesztést segítik.';
  }

  @override
  String get donateBody2 =>
      'Az adományozás nem kötelező. Minden funkció ugyanúgy elérhető marad, akár adományozol, akár nem.';

  @override
  String get donateCustomAmount => 'Más összeg';

  @override
  String get donateCustomAmountTitle => 'Add meg az összeget';

  @override
  String get donatePaymentUnavailable => 'Az adományozás még nem érhető el. Köszi, hogy gondoltál rá.';
}
