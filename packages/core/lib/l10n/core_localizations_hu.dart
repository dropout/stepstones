// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'core_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class CoreLocalizationsHu extends CoreLocalizations {
  CoreLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get save => 'Mentés';

  @override
  String get close => 'Bezárás';

  @override
  String get profileDeleteTitle => 'Profil törlése';

  @override
  String get profileDeleteQuestion => 'Ezzel véglegesen törlöd az összes adatodat. Ez nem vonható vissza.';

  @override
  String get profileDeleteCancel => 'Mégse';

  @override
  String get profileDeleteYes => 'Törlés';

  @override
  String get imageNotSafeDialogTitle => 'Nem megfelelő kép';

  @override
  String get imageNotSafeDialogText => 'Előfordulhat, hogy a kép nem megfelelő tartalmú. Kérlek, válassz másik képet.';

  @override
  String get imageNotSafeDialogButtonText => 'Bezárás';

  @override
  String get photoAccessDialogTitle => 'Nem érhetők el a fotók';

  @override
  String get photoAccessDialogText =>
      'Nincs hozzáférés a fotóidhoz. A profilképed módosításához nyisd meg a \'Beállítások\' menüt, és engedélyezd a hozzáférést a fotókhoz.';

  @override
  String get photoAccessDialogButtonText => 'Bezárás';

  @override
  String get profileSignoutTitle => 'Kijelentkezés';

  @override
  String get profileSignoutQuestion => 'Bármikor újra bejelentkezhetsz.';

  @override
  String get profileSignoutCancel => 'Mégse';

  @override
  String get profileSignoutYes => 'Kijelentkezés';

  @override
  String get signOutSuccessfulMessage => 'Kijelentkeztél.';

  @override
  String get locationInputPlaceholder => 'Keresd meg a városodat…';

  @override
  String get locationInputNoSelection => 'Még nincs kiválasztott város';

  @override
  String get locationInputCurrentSelection => 'Jelenlegi választás:';

  @override
  String get locationInputErrorMessage => 'Valami hiba történt.\nKérlek, próbáld újra.';

  @override
  String get locationSearchInputPlaceholder => 'Kezdd el beírni a városod nevét…';

  @override
  String get locationInputLabel => 'Város';

  @override
  String get locationInputRationaleTitle => 'Miért érdemes helyet megadni?';

  @override
  String get locationInputRationaleBody =>
      'A városod megadásával megtalálhatod a közeledben élő gyakorlókat, akik veled együtt gyakoroltak.\n\nA városodat sosem osztjuk meg. Csak a közeli gyakorlók megtalálására használjuk.\n\nA készüléked helymeghatározását sosem használjuk, csak a megadott várost.\nA városodat bármikor módosíthatod vagy törölheted.';

  @override
  String get locationSearchSheetTitle => 'Város keresése';

  @override
  String get locationSearchResultsTitle => 'Találatok';

  @override
  String get locationInputClearSelectionButton => 'Kiválasztás törlése';

  @override
  String get locationSearchInProgressMessage => 'A városod keresése…';

  @override
  String get locationSelectionSavingMessage => 'Egy pillanat…\nMentjük a városodat.';

  @override
  String minutesPlural(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'perc',
      many: 'perc',
      few: 'perc',
      two: 'perc',
      one: 'perc',
      zero: 'perc',
    );
    return '$_temp0';
  }

  @override
  String get minutesAbbr => 'p';

  @override
  String get hoursAbbr => 'ó';

  @override
  String get millionShort => 'm';

  @override
  String get million => 'millió';

  @override
  String get thousandShort => 'e';

  @override
  String get thousand => 'ezer';

  @override
  String get startTimerButtonText => 'Start';

  @override
  String get processingActionButtonIdle => 'Tovább';

  @override
  String get processingActionButtonProcessing => 'Folyamatban…';

  @override
  String get processingActionButtonCompleted => 'Kész';

  @override
  String get errorHeadline => 'Valami hiba történt';

  @override
  String get errorText => 'Kérlek, próbáld újra.';

  @override
  String get errorButtonText => 'Bezárás';

  @override
  String get noSound => 'Nincs hang';

  @override
  String get inputSoundVibrate => 'Rezgés';

  @override
  String get inputSoundSmallBell => 'Kis harang';

  @override
  String get inputSoundTriangle => 'Háromszög';

  @override
  String get inputSoundChukpi => 'Chukpi';
}
