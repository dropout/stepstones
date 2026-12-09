import 'package:support/support.dart';
import 'package:get_it/get_it.dart';

import 'package:core/core.dart';
import 'package:auth/auth.dart';
import 'package:home/home.dart';
import 'package:profile/profile.dart';
import 'package:stats/stats.dart';
import 'package:session/session.dart';
import 'package:timer/timer.dart';
import 'package:chanting/chanting.dart';
import 'package:social/social.dart';
// Demo recording: uncomment with the call below; never commit enabled.
// import 'package:social/testing.dart';


extension AppDependencyInjection on GetIt {

  Future<void> registerDependencies({required SupportConfig supportConfig}) async {
    await registerCoreDependencies();
    registerAuthModuleDependencies();
    registerProfileModuleDependencies();
    
    registerSocialModuleDependencies();
    registerSessionModuleDependencies();
    registerStatsModuleDependencies();
    registerTimerModuleDependencies();
    registerChantingModuleDependencies();
    registerHomeModuleDependencies();
    registerSupportModuleDependencies(supportConfig);

    // Bus handlers start before any UI runs so no completion event is missed.
    startSessionEventHandlers();
    startProfileEventHandlers();
    startStatsEventHandlers();

    // Links store purchases to the signed-in account from the first auth event.
    await startSupportModule();

    // Demo recording: fake presence list with portrait photos.
    // await useFakePresenceForRecording();
  }

}
