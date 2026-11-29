// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'chanting_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ChantingLocalizationsEn extends ChantingLocalizations {
  ChantingLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String minutesPluralWithNumber(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      many: '$count minutes',
      few: '$count minutes',
      two: '$count minutes',
      one: '$count minute',
      zero: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String get statsTotal => 'Total';

  @override
  String get chantingTitle => 'Chanting';

  @override
  String get chantingSignInRequired =>
      'Chanting is available after you sign in.';

  @override
  String get chantingAddChantSheetTitle => 'Add chant';

  @override
  String get chantingAddChantSheetEmptyState => 'No chants available.';

  @override
  String get chantingAddChantListItemAddAction => 'Add to playlist';

  @override
  String get chantingAddChantListItemAddedAction => 'Added';

  @override
  String get chantingPlaylistSheetTitle => 'Playlist';

  @override
  String get chantingPlaylistBadgePlaying => 'Playing';

  @override
  String get chantingPlaylistBadgePaused => 'Paused';

  @override
  String get chantingPlaylistEmptyTitle => 'Your playlist is empty.';

  @override
  String get chantingPlaylistEmptyDescription =>
      'You can add chants with the + button.';

  @override
  String get chantingPlayerLoading => 'Preparing your session…';

  @override
  String get chantingExitFinishOrDiscardTitle => 'End session?';

  @override
  String get chantingExitFinishOrDiscardMessage =>
      'You can finish now and save the chants you\'ve completed, or discard this session.';

  @override
  String get chantingExitFinish => 'Finish';

  @override
  String get chantingExitDiscard => 'Discard';

  @override
  String get chantingExitEndSessionTitle => 'End session?';

  @override
  String get chantingExitEndSessionMessage =>
      'You haven\'t completed a chant yet, so this session won\'t be saved.';

  @override
  String get chantingExitEndSession => 'End session';

  @override
  String get chantingExitCancel => 'Cancel';
}
