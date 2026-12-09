// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'profile_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ProfileLocalizationsEn extends ProfileLocalizations {
  ProfileLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get profile => 'Profile';

  @override
  String get sessionsHistory => 'Sessions';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get support => 'Support Stepstones';

  @override
  String get profileImageLabel => 'Profile image';

  @override
  String get profileFirstnameLabel => 'First name (required)';

  @override
  String get profileLastnameLabel => 'Last name (required)';

  @override
  String get profileLocationLabel => 'City';

  @override
  String get onboardingWelcomeTitle => 'Thanks for signing in';

  @override
  String get onboardingWelcomeDescription => 'Your profile comes with:';

  @override
  String get onboardingBenefitChanting => 'Start chanting right away.';

  @override
  String get onboardingBenefitPresence => 'See who is practicing with you. Optional.';

  @override
  String get onboardingBenefitStats => 'Follow your practice over time.';

  @override
  String get onboardingBenefitChantingTitle => 'Chanting library';

  @override
  String get onboardingBenefitPresenceTitle => 'Presence';

  @override
  String get onboardingBenefitStatsTitle => 'Statistics';

  @override
  String get onboardingCheckProfilePrompt => 'First, check that your profile details are correct.';

  @override
  String get profileWizardTitle => 'Finish your profile';

  @override
  String get profileWizardDescription => 'A few details are still missing. We\'ll ask for:';

  @override
  String get profileWizardStepBasicsTitle => 'Name and photo';

  @override
  String get profileWizardStepBasics => 'Check your name. A photo is optional.';

  @override
  String get profileWizardStepFeaturesTitle => 'Statistics and Presence';

  @override
  String get profileWizardStepFeatures => 'Choose which features to turn on.';

  @override
  String get profileWizardStepLocationTitle => 'City';

  @override
  String get profileWizardStepLocation => 'Only if you use Presence. Optional.';

  @override
  String get profileWizardDuration => 'Takes less than a minute.';

  @override
  String get profileBasicsTitle => 'Your name and photo';

  @override
  String get profileBasicsDescription => 'Check that your name is correct. A photo is optional.';

  @override
  String get profileSettings => 'Settings';

  @override
  String get profileStats => 'Statistics';

  @override
  String get signOut => 'Sign out';

  @override
  String get deleteProfileScreenTitle => 'Delete profile';

  @override
  String get deleteProfileScreenText => 'For your security, please sign in again to delete your profile.';

  @override
  String get deleteProfileScreenAccountMismatch =>
      'That\'s a different account. Sign in with the account you want to delete.';

  @override
  String get deleteProfileScreenSuccessTitle => 'Your profile\nis deleted.';

  @override
  String get deleteProfileScreenOkayButtonText => 'Close';

  @override
  String get milestones => 'Stepstones';

  @override
  String get consecutiveDays => 'Consecutive days';

  @override
  String get statsSignedUp => 'Joined';

  @override
  String get statsFirstSession => 'First session';

  @override
  String get statsLastSession => 'Last session';

  @override
  String get statsCurrentStreak => 'Current streak';

  @override
  String get statsStartedAt => 'Started at';

  @override
  String get statsNotyetStarted => 'Not yet started';

  @override
  String get statsLastCheckedAt => 'Last checked';

  @override
  String get statsNotyetChecked => 'Not yet checked';

  @override
  String get statsLongestStreak => 'Longest streak';

  @override
  String get statsSummary => 'Summary';

  @override
  String get statsTotalTimeSpent => 'Total time';

  @override
  String get statsTotalSessions => 'Total sessions';

  @override
  String get statsTotalDays => 'Total days';

  @override
  String get statsCount => 'Count';

  @override
  String get statsNextMilestone => 'Next stepstone';

  @override
  String statsNextMilestoneIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Next stepstone in $count more days.',
      many: 'Next stepstone in $count more days.',
      few: 'Next stepstone in $count more days.',
      two: 'Next stepstone in $count more days.',
      one: 'Next stepstone in $count more day.',
      zero: 'Next stepstone in $count more days.',
    );
    return '$_temp0';
  }

  @override
  String statsNextMilestoneInShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count more days',
      many: 'In $count more days',
      few: 'In $count more days',
      two: 'In $count more days',
      one: 'In $count more day',
      zero: 'In $count more days',
    );
    return '$_temp0';
  }

  @override
  String get statsNextMilestoneCompletedText => 'You\'ve reached a new stepstone.';

  @override
  String sessionsPlural(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sessions',
      many: 'sessions',
      few: 'sessions',
      two: 'sessions',
      one: 'session',
      zero: 'session',
    );
    return '$_temp0';
  }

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
  String daysPlural(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      many: 'days',
      few: 'days',
      two: 'days',
      one: 'day',
      zero: 'day',
    );
    return '$_temp0';
  }

  @override
  String get notAvailableAbbr => 'N/A';

  @override
  String get statsEnabledTitle => 'Use Statistics';

  @override
  String get statsEnabledDescription =>
      'When this is on, your practice time, consecutive days and stepstones are counted and shown. When it\'s off, nothing new is counted and Statistics are hidden. Your sessions are still saved.';

  @override
  String get usePresenceFeatureTitle => 'Use Presence';

  @override
  String get usePresenceFeatureDescription =>
      'When this is on, you can see who else is practicing right now, and they can see you. When it\'s off, you don\'t see others and they don\'t see you.';

  @override
  String get clearCache => 'Clear cache';

  @override
  String get clearCacheDescription =>
      'Clears downloaded chant audio and lyrics to free up storage space. You\'ll need to download them again to play those chants.';

  @override
  String get healthConnect_initializingTitle_ios => 'Save completed sessions to\nApple Health';

  @override
  String get healthConnect_initializingText_ios => 'Checking availability…';

  @override
  String get healthConnect_initializingTitle_android => 'Save completed sessions to\nGoogle Health Connect';

  @override
  String get healthConnect_initializingText_android => 'Checking availability…';

  @override
  String get healthConnect_serviceNotAvailableTitle_ios => 'Save completed sessions to\nApple Health';

  @override
  String get healthConnect_serviceNotAvailableText_ios =>
      'Apple Health isn\'t available on this device. Check that the Health app is installed.';

  @override
  String get healthConnect_serviceNotAvailableTitle_android => 'Save completed sessions to\nGoogle Health Connect';

  @override
  String get healthConnect_serviceNotAvailableText_android =>
      'Google Health Connect isn\'t available on this device. Check that your device has the latest updates installed.';

  @override
  String get healthConnect_readyTitle_ios => 'Save completed sessions to\nApple Health';

  @override
  String get healthConnect_readyText_ios =>
      'Save your practice time to Apple Health, so your health data stays in one place.';

  @override
  String get healthConnect_readyTitle_android => 'Save completed sessions to\nGoogle Health Connect';

  @override
  String get healthConnect_readyText_android => 'Keep your practice time in sync with Google Health Connect.';

  @override
  String get healthConnect_unnecessaryTitle_ios => 'Save completed sessions to\nApple Health';

  @override
  String get healthConnect_unnecessaryText_ios =>
      'Keep your practice time in sync with Apple Health. To manage permissions, open \'Settings\', then \'Apps\', then \'Health\', then \'Data Access & Devices\'.';

  @override
  String get healthConnect_unnecessaryTitle_android => 'Save completed sessions to\nGoogle Health Connect';

  @override
  String get healthConnect_unnecessaryText_android =>
      'Keep your practice time in sync with Google Health Connect. To manage permissions, open \'Settings\', then \'Security & Privacy\', then \'Privacy\', then \'Health Connect\'.';

  @override
  String profileWizardStepLabel(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get profileWizardCheck => 'Check';

  @override
  String get profileWizardContinue => 'Continue';

  @override
  String get profileWizardFinish => 'Finish';

  @override
  String get profileWizardSkip => 'Not now';

  @override
  String get onboardingFeaturesTitle => 'Choose what you see';

  @override
  String get onboardingFeaturesDescription =>
      'Two optional features shape your practice. You can change them anytime in \'Settings\'.';

  @override
  String get onboardingStatsExplanation =>
      'Statistics show your practice time, consecutive days and stepstones. Follow your progress and keep your practice steady.';

  @override
  String get onboardingPresenceExplanation =>
      'Presence shows who else is practicing at the same time as you, and shows you to them. Enjoy the support of other practitioners, and offer yours too. When it\'s off, you don\'t see others and they don\'t see you.';

  @override
  String get locationPitchTitle => 'See who is practicing near you';

  @override
  String get locationPitchBody =>
      'Add your city to see practitioners near you who you have practiced with.\n\nWe only use the city you enter, never your device\'s location services.\n\nYou can change or remove it anytime.';

  @override
  String get locationPromptAction => 'Add my city';

  @override
  String get locationSavedTitle => 'Thank you';

  @override
  String locationSavedBody(String city) {
    return '$city is saved.\nPractitioners closest to you now appear first in Presence.';
  }

  @override
  String statsSinceDate(String date) {
    return 'Since $date';
  }

  @override
  String get profileImageUploadError => 'Your photo couldn\'t be uploaded. Please try again.';

  @override
  String get profileSaveButtonIdle => 'Save';

  @override
  String get profileSaveButtonSaving => 'Saving…';

  @override
  String get profileSaveButtonSaved => 'Saved';
}
