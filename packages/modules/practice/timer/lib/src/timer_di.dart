import 'package:auth/auth.dart';

import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:get_it/get_it.dart';

import 'package:firebase_provider/firebase_provider.dart';
import 'package:core/core.dart';
import 'package:go_router/go_router.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';
import 'package:timer/src/audio/so_timer_audio_handler.dart';
import 'package:timer/src/data/service/default_timer_app_port.dart';
import 'package:timer/src/data/service/default_timer_navigator.dart';
import 'package:timer/src/domain/port/timer_app_port.dart';
import 'package:timer/src/public/model/timer_settings.dart';
import 'package:timer/src/public/viewmodel/timer_settings_cubit.dart';
import 'package:timer/src/data/service/default_timer_audio_service.dart';
import 'package:timer/src/data/datasource/firebase_timer_settings_history_data_provider.dart';
import 'package:timer/src/data/datasource/timer_settings_history_data_provider.dart';
import 'package:timer/src/data/repository/default_timer_settings_history_repository.dart';
import 'package:timer/src/domain/repository/timer_settings_history_repository.dart';
import 'package:timer/src/domain/service/timer_audio_service.dart';
import 'package:timer/src/domain/usecase/complete_timer_use_case.dart';
import 'package:timer/src/domain/usecase/configure_event_scheduler_use_case.dart';
import 'package:timer/src/domain/usecase/playback_state_change_use_case.dart';
import 'package:timer/src/domain/usecase/start_timer_use_case.dart';
import 'package:timer/src/presentation/viewmodel/timer_cubit.dart';
import 'package:timer/src/presentation/viewmodel/timer_settings_history/timer_settings_history_cubit.dart';

extension TimerModuleDependencyInjection on GetIt {
  void registerTimerModuleDependencies() {
    registerLazySingleton<TimerNavigator>(() => DefaultTimerNavigator(get<GoRouter>()));

    // Audio handler
    registerFactory<SoTimerAudioHandler>(
      () => SoTimerAudioHandler(
        soloud: SoLoud.instance,
        sources: SoundSourceCache.instance,
      ),
    );

    // Data providers
    registerLazySingleton<TimerSettingsHistoryDataProviderFactory>(
      () =>
          (profileId) => FirebaseTimerSettingsHistoryDataProvider(
            get<FirebaseProvider>().firestore,
            profileId,
          ),
    );

    // Repositories
    registerLazySingleton<TimerSettingsHistoryRepository>(
      () => DefaultTimerSettingsHistoryRepository(
        providerFactory: get<TimerSettingsHistoryDataProviderFactory>(),
      ),
    );

    // Services
    registerFactory<DefaultTimerAudioService>(
      () => DefaultTimerAudioService(get<AppAudioHandler>()),
    );

    registerFactory<TimerAppPort>(
      () => DefaultTimerAppPort(
        authPublicApi: get<AuthPublicApi>(),
        profilePublicApi: get<ProfilePublicApi>(),
        socialPublicApi: get<SocialPublicApi>(),
        eventBus: get<AppEventBus>(),
      ),
    );

    // Use Cases
    registerFactoryParam<ConfigureEventSchedulerUseCase, TimerEventScheduler, void>((eventScheduler, _) {
      return ConfigureEventSchedulerUseCase(eventScheduler: eventScheduler);
    });

    registerFactoryParam<StartTimerUseCase, TimerEventScheduler, void>((
      eventScheduler,
      _,
    ) {
      return StartTimerUseCase(
        timerAppPort: get<TimerAppPort>(),
        timerAudioService: get<DefaultTimerAudioService>(),
        eventScheduler: eventScheduler,
        timerSettingsHistoryRepository: get<TimerSettingsHistoryRepository>(),
        crashlyticsService: get<CrashlyticsService>(),
      );
    });

    registerFactoryParam<CompleteTimerUseCase, TimerAudioService, TimerEventScheduler>((
      timerAudioService,
      eventScheduler,
    ) {
      return CompleteTimerUseCase(
        timerAudioService: timerAudioService,
        eventScheduler: eventScheduler,
        idGeneratorService: get<IdGeneratorService>(),
        timerAppPort: get<TimerAppPort>(),
      );
    });

    // ViewModels
    // Timer Settings History Cubit
    registerFactory<TimerSettingsHistoryCubit>(
      () => TimerSettingsHistoryCubit(
        timerSettingsHistoryRepository: get<TimerSettingsHistoryRepository>(),
        crashlyticsService: get<CrashlyticsService>(),
        timerSettingsCubit: get<TimerSettingsCubit>(),
      ),
    );

    // Timer Settings Cubit
    registerLazySingleton<TimerSettingsCubit>(
      () => TimerSettingsCubit(crashlyticsService: get<CrashlyticsService>()),
    );

    // Timer Cubit with parameterized TimerSettings
    registerFactoryParam<TimerCubit, TimerSettings, void>((
      timerSettings,
      _,
    ) {
      final audioService = get<DefaultTimerAudioService>();
      final timerEventScheduler = TimerEventScheduler(
        source: TimerAudioServiceElapsedTimeSource(audioService),
      );
      return TimerCubit(
        sessionNavigator: get<SessionNavigator>(),
        audioService: audioService,
        eventScheduler: timerEventScheduler,
        crashlyticsService: get<CrashlyticsService>(),
        configureEventSchedulerUseCase: ConfigureEventSchedulerUseCase(
          eventScheduler: timerEventScheduler,
        ),
        startTimerUseCase: get<StartTimerUseCase>(param1: timerEventScheduler),
        playbackStateChangeUseCase: PlaybackStateChangeUseCase(),
        completeTimerUseCase: get<CompleteTimerUseCase>(
          param1: audioService,
          param2: timerEventScheduler,
        ),
        timerSettings: timerSettings,
      );
    });
  }
}
