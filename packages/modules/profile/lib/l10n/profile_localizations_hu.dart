// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'profile_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class ProfileLocalizationsHu extends ProfileLocalizations {
  ProfileLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get profile => 'Profil';

  @override
  String get sessionsHistory => 'Gyakorlások';

  @override
  String get editProfile => 'Profil szerkesztése';

  @override
  String get donate => 'Adományozás';

  @override
  String get profileImageLabel => 'Profilkép';

  @override
  String get profileFirstnameLabel => 'Keresztnév (kötelező)';

  @override
  String get profileLastnameLabel => 'Vezetéknév (kötelező)';

  @override
  String get profileLocationLabel => 'Város';

  @override
  String get onboardingWelcomeTitle => 'Köszönjük, hogy bejelentkeztél';

  @override
  String get onboardingWelcomeDescription => 'A profiloddal ezeket kapod:';

  @override
  String get onboardingBenefitChanting => 'Azonnal elkezdhetsz énekelni.';

  @override
  String get onboardingBenefitPresence => 'Láthatod, kik gyakorolnak veled. Nem kötelező.';

  @override
  String get onboardingBenefitStats => 'Követheted a gyakorlásod alakulását.';

  @override
  String get onboardingBenefitChantingTitle => 'Énekkönyvtár';

  @override
  String get onboardingBenefitPresenceTitle => 'Jelenlét';

  @override
  String get onboardingBenefitStatsTitle => 'Statisztika';

  @override
  String get onboardingCheckProfilePrompt => 'Először ellenőrizd, hogy helyesek-e a profilod adatai.';

  @override
  String get profileWizardTitle => 'Egészítsd ki a profilodat';

  @override
  String get profileWizardDescription => 'Még néhány adat hiányzik. Ezeket kérjük:';

  @override
  String get profileWizardStepBasicsTitle => 'Név és fotó';

  @override
  String get profileWizardStepBasics => 'Ellenőrizd a neved. A fotó nem kötelező.';

  @override
  String get profileWizardStepFeaturesTitle => 'Statisztika és Jelenlét';

  @override
  String get profileWizardStepFeatures => 'Válaszd ki, mely funkciókat kapcsolod be.';

  @override
  String get profileWizardStepLocationTitle => 'Város';

  @override
  String get profileWizardStepLocation => 'Csak ha használod a Jelenlétet. Nem kötelező.';

  @override
  String get profileWizardDuration => 'Kevesebb, mint egy perc.';

  @override
  String get profileBasicsTitle => 'A neved és a fotód';

  @override
  String get profileBasicsDescription => 'Ellenőrizd, hogy helyes-e a neved. A fotó nem kötelező.';

  @override
  String get profileSettings => 'Beállítások';

  @override
  String get profileStats => 'Statisztika';

  @override
  String get signOut => 'Kijelentkezés';

  @override
  String get deleteProfileScreenTitle => 'Profil törlése';

  @override
  String get deleteProfileScreenText => 'A profilod törléséhez biztonsági okokból újra be kell jelentkezned.';

  @override
  String get deleteProfileScreenAccountMismatch =>
      'Ez egy másik fiók. Azzal a fiókkal jelentkezz be, amelyiket törölni szeretnéd.';

  @override
  String get deleteProfileScreenSuccessTitle => 'A profilod\ntörlődött.';

  @override
  String get deleteProfileScreenOkayButtonText => 'Bezárás';

  @override
  String get milestones => 'Lépőkövek';

  @override
  String get consecutiveDays => 'Egymást követő napok';

  @override
  String get statsSignedUp => 'Csatlakozás';

  @override
  String get statsFirstSession => 'Első gyakorlás';

  @override
  String get statsLastSession => 'Legutóbbi gyakorlás';

  @override
  String get statsCurrentStreak => 'Aktuális sorozat';

  @override
  String get statsStartedAt => 'Kezdete';

  @override
  String get statsNotyetStarted => 'Még nem kezdted el';

  @override
  String get statsLastCheckedAt => 'Legutolsó ellenőrzés';

  @override
  String get statsNotyetChecked => 'Még nincs ellenőrizve';

  @override
  String get statsLongestStreak => 'Leghosszabb sorozat';

  @override
  String get statsSummary => 'Összesítés';

  @override
  String get statsTotalTimeSpent => 'Összes idő';

  @override
  String get statsTotalSessions => 'Összes gyakorlás';

  @override
  String get statsTotalDays => 'Összes nap';

  @override
  String get statsCount => 'Darab';

  @override
  String get statsNextMilestone => 'Következő lépőkő';

  @override
  String statsNextMilestoneIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count nap a következő lépőkőig.',
      many: 'Még $count nap a következő lépőkőig.',
      few: 'Még $count nap a következő lépőkőig.',
      two: 'Még $count nap a következő lépőkőig.',
      one: 'Még $count nap a következő lépőkőig.',
      zero: 'Még $count nap a következő lépőkőig.',
    );
    return '$_temp0';
  }

  @override
  String statsNextMilestoneInShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap múlva',
      many: '$count nap múlva',
      few: '$count nap múlva',
      two: '$count nap múlva',
      one: '$count nap múlva',
      zero: '$count nap múlva',
    );
    return '$_temp0';
  }

  @override
  String get statsNextMilestoneCompletedText => 'Elértél egy új lépőkövet.';

  @override
  String sessionsPlural(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gyakorlás',
      many: 'gyakorlás',
      few: 'gyakorlás',
      two: 'gyakorlás',
      one: 'gyakorlás',
      zero: 'gyakorlás',
    );
    return '$_temp0';
  }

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
  String daysPlural(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nap',
      many: 'nap',
      few: 'nap',
      two: 'nap',
      one: 'nap',
      zero: 'nap',
    );
    return '$_temp0';
  }

  @override
  String get notAvailableAbbr => 'N/A';

  @override
  String get statsEnabledTitle => 'Statisztika használata';

  @override
  String get statsEnabledDescription =>
      'Ha be van kapcsolva, számoljuk és mutatjuk a gyakorlással töltött időt, az egymást követő napokat és a lépőköveket. Ha ki van kapcsolva, nem számolunk újat, és a Statisztika rejtve marad. A gyakorlásaidat ilyenkor is mentjük.';

  @override
  String get usePresenceFeatureTitle => 'Jelenlét használata';

  @override
  String get usePresenceFeatureDescription =>
      'Ha be van kapcsolva, láthatod, ki gyakorol még éppen most, és ők is látnak téged. Ha ki van kapcsolva, te sem látsz másokat, és ők sem látnak téged.';

  @override
  String get clearCache => 'Gyorsítótár törlése';

  @override
  String get clearCacheDescription =>
      'Törli a letöltött énekek hangját és szövegét, hogy tárhelyet szabadítson fel. Ezeket az énekeket lejátszás előtt újra le kell töltened.';

  @override
  String get healthConnect_initializingTitle_ios => 'Befejezett gyakorlások mentése az\nApple Health-be';

  @override
  String get healthConnect_initializingText_ios => 'Elérhetőség ellenőrzése…';

  @override
  String get healthConnect_initializingTitle_android => 'Befejezett gyakorlások mentése a\nGoogle Health Connect-be';

  @override
  String get healthConnect_initializingText_android => 'Elérhetőség ellenőrzése…';

  @override
  String get healthConnect_serviceNotAvailableTitle_ios => 'Befejezett gyakorlások mentése az\nApple Health-be';

  @override
  String get healthConnect_serviceNotAvailableText_ios =>
      'Az Apple Health nem érhető el ezen a készüléken. Ellenőrizd, hogy telepítve van-e az Egészség app.';

  @override
  String get healthConnect_serviceNotAvailableTitle_android =>
      'Befejezett gyakorlások mentése a\nGoogle Health Connect-be';

  @override
  String get healthConnect_serviceNotAvailableText_android =>
      'A Google Health Connect nem érhető el ezen a készüléken. Ellenőrizd, hogy telepítve vannak-e a legfrissebb frissítések.';

  @override
  String get healthConnect_readyTitle_ios => 'Befejezett gyakorlások mentése az\nApple Health-be';

  @override
  String get healthConnect_readyText_ios =>
      'Elmentheted a gyakorlással töltött idődet az Apple Health-be, így egy helyen lesznek az egészségügyi adataid.';

  @override
  String get healthConnect_readyTitle_android => 'Befejezett gyakorlások mentése a\nGoogle Health Connect-be';

  @override
  String get healthConnect_readyText_android =>
      'A gyakorlással töltött időd szinkronban maradhat a Google Health Connecttel.';

  @override
  String get healthConnect_unnecessaryTitle_ios => 'Befejezett gyakorlások mentése az\nApple Health-be';

  @override
  String get healthConnect_unnecessaryText_ios =>
      'A gyakorlással töltött időd szinkronban marad az Apple Health-tel. Az engedélyek kezeléséhez nyisd meg a \'Beállítások\', majd az \'Appok\', majd az \'Egészség\', majd az \'Adathozzáférés és eszközök\' menüt.';

  @override
  String get healthConnect_unnecessaryTitle_android => 'Befejezett gyakorlások mentése a\nGoogle Health Connect-be';

  @override
  String get healthConnect_unnecessaryText_android =>
      'A gyakorlással töltött időd szinkronban marad a Google Health Connecttel. Az engedélyek kezeléséhez nyisd meg a \'Beállítások\', majd a \'Biztonság és adatvédelem\', majd az \'Adatvédelem\', majd a \'Health Connect\' menüt.';

  @override
  String profileWizardStepLabel(int current, int total) {
    return '$current/$total';
  }

  @override
  String get profileWizardCheck => 'Ellenőrzés';

  @override
  String get profileWizardContinue => 'Tovább';

  @override
  String get profileWizardFinish => 'Befejezés';

  @override
  String get profileWizardSkip => 'Most nem';

  @override
  String get onboardingFeaturesTitle => 'Válaszd ki, mit szeretnél látni';

  @override
  String get onboardingFeaturesDescription =>
      'Két nem kötelező funkció alakítja a gyakorlásodat. Bármikor módosíthatod őket a \'Beállítások\' menüben.';

  @override
  String get onboardingStatsExplanation =>
      'A statisztikák mutatják a gyakorlással töltött időt, az egymást követő napokat és a lépőköveket. Kövesd a fejlődésedet, és tartsd egyenletesen a gyakorlásodat.';

  @override
  String get onboardingPresenceExplanation =>
      'A Jelenlét megmutatja, ki gyakorol még veled egy időben, és téged is megmutat nekik. Élvezd a többi gyakorló támogatását, és te is támogathatod őket. Ha ki van kapcsolva, te sem látsz másokat, és ők sem látnak téged.';

  @override
  String get locationPitchTitle => 'Nézd meg, ki gyakorol a közeledben';

  @override
  String get locationPitchBody =>
      'Add meg a városodat, és láthatod a közeledben élő gyakorlókat, akikkel együtt gyakoroltál.\n\nCsak a megadott várost használjuk, a készüléked helymeghatározását soha.\n\nBármikor módosíthatod vagy törölheted.';

  @override
  String get locationPromptAction => 'Város megadása';

  @override
  String get locationSavedTitle => 'Köszönjük';

  @override
  String locationSavedBody(String city) {
    return '$city elmentve.\nMostantól a hozzád legközelebb gyakorlók jelennek meg elsőként a Jelenlétben.';
  }

  @override
  String statsSinceDate(String date) {
    return '$date óta';
  }

  @override
  String get profileImageUploadError => 'Nem sikerült feltölteni a fotódat. Kérlek, próbáld újra.';

  @override
  String get profileSaveButtonIdle => 'Mentés';

  @override
  String get profileSaveButtonSaving => 'Mentés…';

  @override
  String get profileSaveButtonSaved => 'Elmentve';
}
