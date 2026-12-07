// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'chanting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class ChantingLocalizationsHu extends ChantingLocalizations {
  ChantingLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String minutesPluralWithNumber(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc',
      many: '$count perc',
      few: '$count perc',
      two: '$count perc',
      one: '$count perc',
      zero: '$count perc',
    );
    return '$_temp0';
  }

  @override
  String get statsTotal => 'Összesen';

  @override
  String get chantingTitle => 'Éneklés';

  @override
  String get chantingSignInRequired => 'Az éneklés bejelentkezés után érhető el.';

  @override
  String get chantingAddChantSheetTitle => 'Ének hozzáadása';

  @override
  String get chantingAddChantSheetEmptyState => 'Nincs elérhető ének.';

  @override
  String get chantingAddChantListItemAddAction => 'Hozzáadás';

  @override
  String get chantingAddChantListItemAddedAction => 'Hozzáadva';

  @override
  String get chantingPlaylistSheetTitle => 'Lejátszási lista';

  @override
  String get chantingPlaylistBadgePlaying => 'Lejátszás';

  @override
  String get chantingPlaylistBadgePaused => 'Szünet';

  @override
  String get chantingPlaylistEmptyTitle => 'A lejátszási lista üres.';

  @override
  String get chantingPlaylistEmptyDescription => 'A + gombbal adhatsz hozzá énekeket.';

  @override
  String get chantingPlayerLoading => 'A gyakorlat előkészítése…';

  @override
  String get chantingExitFinishOrDiscardTitle => 'Befejezed az éneklést?';

  @override
  String get chantingExitFinishOrDiscardMessage =>
      'Most befejezheted, és elmentjük a befejezett énekeket, vagy elvetheted ezt az éneklést.';

  @override
  String get chantingExitFinish => 'Befejezés';

  @override
  String get chantingExitDiscard => 'Elvetés';

  @override
  String get chantingExitEndSessionTitle => 'Befejezed az éneklést?';

  @override
  String get chantingExitEndSessionMessage => 'Még egy éneket sem fejeztél be, ezért ez az éneklés nem lesz elmentve.';

  @override
  String get chantingExitEndSession => 'Befejezés';

  @override
  String get chantingExitCancel => 'Mégse';
}
