// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'core_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CoreLocalizationsEn extends CoreLocalizations {
  CoreLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get profileDeleteTitle => 'Delete profile';

  @override
  String get profileDeleteQuestion => 'This permanently deletes all your data. It can\'t be undone.';

  @override
  String get profileDeleteCancel => 'Cancel';

  @override
  String get profileDeleteYes => 'Delete';

  @override
  String get imageNotSafeDialogTitle => 'Unsafe image';

  @override
  String get imageNotSafeDialogText =>
      'The selected image may contain inappropriate content. Please choose a different image.';

  @override
  String get imageNotSafeDialogButtonText => 'Close';

  @override
  String get photoAccessDialogTitle => 'Can\'t access photos';

  @override
  String get photoAccessDialogText =>
      'Stepstones doesn\'t have access to your photos. To change your profile photo, open \'Settings\' and allow access to photos.';

  @override
  String get photoAccessDialogButtonText => 'Close';

  @override
  String get profileSignoutTitle => 'Sign out';

  @override
  String get profileSignoutQuestion => 'You can sign in again at any time.';

  @override
  String get profileSignoutCancel => 'Cancel';

  @override
  String get profileSignoutYes => 'Sign out';

  @override
  String get signOutSuccessfulMessage => 'You\'re signed out.';

  @override
  String get locationInputPlaceholder => 'Search your city…';

  @override
  String get locationInputNoSelection => 'No city selected yet';

  @override
  String get locationInputCurrentSelection => 'Current selection:';

  @override
  String get locationInputErrorMessage => 'Something went wrong.\nPlease try again.';

  @override
  String get locationSearchInputPlaceholder => 'Start typing your city name…';

  @override
  String get locationInputLabel => 'City';

  @override
  String get locationInputRationaleTitle => 'Why set a location?';

  @override
  String get locationInputRationaleBody =>
      'Adding your city lets you find practitioners in your area who were practicing with you.\n\nWe never share your city. It\'s only used to find practitioners nearby.\n\nYour device\'s location services are never used, only the city you enter.\nYou can change or remove your city at any time.';

  @override
  String get locationSearchSheetTitle => 'City search';

  @override
  String get locationSearchResultsTitle => 'Results';

  @override
  String get locationInputClearSelectionButton => 'Clear selection';

  @override
  String get locationSearchInProgressMessage => 'Searching for your city…';

  @override
  String get locationSelectionSavingMessage => 'Just a moment…\nSaving your city.';

  @override
  String minutesPlural(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minutes',
      many: 'minutes',
      few: 'minutes',
      two: 'minutes',
      one: 'minute',
      zero: 'minute',
    );
    return '$_temp0';
  }

  @override
  String get minutesAbbr => 'm';

  @override
  String get hoursAbbr => 'h';

  @override
  String get millionShort => 'm';

  @override
  String get million => 'million';

  @override
  String get thousandShort => 'k';

  @override
  String get thousand => 'thousand';

  @override
  String get startTimerButtonText => 'Start';

  @override
  String get processingActionButtonIdle => 'Continue';

  @override
  String get processingActionButtonProcessing => 'Processing…';

  @override
  String get processingActionButtonCompleted => 'Done';

  @override
  String get errorHeadline => 'Something went wrong';

  @override
  String get errorText => 'Please try again.';

  @override
  String get errorButtonText => 'Close';

  @override
  String get noSound => 'No sound';

  @override
  String get inputSoundVibrate => 'Vibrate';

  @override
  String get inputSoundSmallBell => 'Small bell';

  @override
  String get inputSoundTriangle => 'Triangle';

  @override
  String get inputSoundChukpi => 'Chukpi';
}
