import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:get_it/get_it.dart';

import 'package:firebase_provider/firebase_provider.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';
import 'package:chanting/src/data/service/default_chanting_app_port.dart';
import 'package:chanting/src/domain/port/chanting_app_port.dart';
import 'package:path_provider/path_provider.dart';

import 'package:chanting/src/chanting_module.dart';
import 'package:chanting/src/audio/so_chanting_audio_handler.dart';
import 'package:chanting/src/drift/chant_cache_database.dart';
import 'package:chanting/src/data/datasource/chant_cache_data_provider.dart';
import 'package:chanting/src/data/datasource/chant_data_provider.dart';
import 'package:chanting/src/data/datasource/drift_chant_cache_data_provider.dart';
import 'package:chanting/src/data/datasource/firebase_chant_data_provider.dart';
import 'package:chanting/src/data/repository/default_chant_cache_data_repository.dart';
import 'package:chanting/src/data/repository/firebase_chant_repository.dart';
import 'package:chanting/src/data/service/chant_asset_downloader.dart';
import 'package:chanting/src/data/service/chant_cache_file_system.dart';
import 'package:chanting/src/data/service/chant_local_resource_resolver.dart';
import 'package:chanting/src/data/service/default_chanting_public_api.dart';
import 'package:chanting/src/data/service/default_chanting_audio_service.dart';
import 'package:chanting/src/data/service/default_lyrics_service.dart';
import 'package:chanting/src/service/chanting_cache_clear_capability.dart';
import 'package:chanting/src/domain/service/chant_cache_validator.dart';
import 'package:chanting/src/domain/repository/chant_cache_data_repository.dart';
import 'package:chanting/src/domain/repository/chant_repository.dart';
import 'package:chanting/src/domain/service/chanting_audio_service.dart';
import 'package:chanting/src/domain/service/chant_cache_services.dart';
import 'package:chanting/src/domain/service/lyrics_service.dart';
import 'package:chanting/src/domain/usecase/cache_chants_use_case.dart';
import 'package:chanting/src/domain/usecase/complete_chanting_use_case.dart';
import 'package:chanting/src/domain/usecase/load_lyrics_use_case.dart';
import 'package:chanting/src/domain/usecase/playback_state_change_use_case.dart';
import 'package:chanting/src/domain/usecase/start_chanting_use_case.dart';
import 'package:chanting/src/presentation/viewmodel/chanting_cubit.dart';
import 'package:chanting/src/public/viewmodel/chanting_settings_cubit.dart';

extension ChantingModuleDependencyInjection on GetIt {
  void registerChantingModuleDependencies() {
    // Audio handler
    registerFactory<SoLoudChantingAudioHandler>(() => SoLoudChantingAudioHandler(soloud: SoLoud.instance));

    // Data Providers
    registerLazySingleton<ChantCacheDataProvider>(() => DriftChantCacheDataProvider(ChantCacheDatabase()));
    registerLazySingleton<ChantDataProvider>(
      () => FirebaseChantsDataProvider(get<FirebaseProvider>().firestore),
    );

    // Repositories
    registerLazySingleton<ChantRepository>(
      () => FirebaseChantRepository(chantDataProvider: get<ChantDataProvider>()),
    );

    registerLazySingleton<ChantCacheRepository>(
      () => DefaultChantCacheDataRepository(
        chantCacheDataProvider: get<ChantCacheDataProvider>(),
        chantCacheFileSystem: get<ChantCacheFileSystem>(),
      ),
    );

    // Services
    registerFactory<ChantingAudioService>(() => DefaultChantingAudioService(get<AppAudioHandler>()));
    registerFactory<ChantingAppPort>(
      () => DefaultChantingAppPort(
        eventBus: get<AppEventBus>(),
        authPublicApi: get<AuthPublicApi>(),
        profilePublicApi: get<ProfilePublicApi>(),
        socialPublicApi: get<SocialPublicApi>(),
      ),
    );
    registerLazySingleton<LyricsService>(() => DefaultLyricsService());
    registerLazySingleton<ChantCacheFileSystem>(
      () => ChantCacheFileSystem(documentsDirectoryProvider: getApplicationDocumentsDirectory),
    );
    registerLazySingleton<ChantLocalResourcesService>(
      () => ChantLocalResourceResolver(chantCacheFileSystem: get<ChantCacheFileSystem>()),
    );
    registerLazySingleton<ChantAssetDownloadService>(
      () => ChantAssetDownloader(
        chantCacheRepo: get<ChantCacheRepository>(),
        chantCacheFileSystem: get<ChantCacheFileSystem>(),
        storageDataProvider: get<StorageDataProvider>(),
      ),
    );
    registerLazySingleton<ChantCacheValidationService>(
      () => ChantCacheValidator(
        chantCacheRepo: get<ChantCacheRepository>(),
        fileAccess: get<ChantCacheFileSystem>(),
      ),
    );

    // Use Cases
    registerFactory<CacheChantsUseCase>(
      () => CacheChantsUseCase(
        chantCacheRepo: get<ChantCacheRepository>(),
        chantCacheValidator: get<ChantCacheValidationService>(),
        chantAssetDownloader: get<ChantAssetDownloadService>(),
        localResourceResolver: get<ChantLocalResourcesService>(),
      ),
    );
    registerFactory<StartChantingUseCase>(
      () => StartChantingUseCase(
        chantRepo: get<ChantRepository>(),
        cacheChantsUseCase: get<CacheChantsUseCase>(),
        chantingAudioService: get<ChantingAudioService>(),
        chantingAppPort: get<ChantingAppPort>(),
      ),
    );
    registerFactory<LoadLyricsUseCase>(() => LoadLyricsUseCase(lyricsService: get<LyricsService>()));
    registerFactory<PlaybackStateChangeUseCase>(() => PlaybackStateChangeUseCase());
    registerFactory<CompleteChantingUseCase>(
      () => CompleteChantingUseCase(
        idGeneratorService: get<IdGeneratorService>(),
        chantingAppPort: get<ChantingAppPort>(),
      ),
    );

    // ViewModels
    registerFactory<ChantingSettingsCubit>(
      () => ChantingSettingsCubit(
        chantingApi: get<ChantingPublicApi>(),
        sharedPreferencesService: get<SharedPreferencesService>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );
    registerFactoryParam<ChantingCubit, ChantingSettings, void>(
      (chantingSettings, _) => ChantingCubit(
        chantingSettings: chantingSettings,
        sessionNavigator: get<SessionNavigator>(),
        audioService: get<ChantingAudioService>(),
        crashlyticsService: get<CrashlyticsService>(),
        startChantingUseCase: get<StartChantingUseCase>(),
        loadLyricsUseCase: get<LoadLyricsUseCase>(),
        playbackStateChangeUseCase: get<PlaybackStateChangeUseCase>(),
        completeChantingUseCase: get<CompleteChantingUseCase>(),
      ),
    );

    // Public API
    registerLazySingleton<ChantingPublicApi>(
      () => DefaultChantingPublicApi(
        chantRepository: get<ChantRepository>(),
        chantCacheRepository: get<ChantCacheRepository>(),
      ),
    );
    registerLazySingleton<ClearCacheCapability>(
      () => ChantingCacheClearCapability(chantCacheRepository: get<ChantCacheRepository>()),
    );
  }
}
