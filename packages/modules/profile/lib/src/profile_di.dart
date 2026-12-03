import 'package:auth/auth.dart';
import 'package:get_it/get_it.dart';

import 'package:firebase_provider/firebase_provider.dart';
import 'package:core/core.dart';
import 'package:go_router/go_router.dart';
import 'package:profile/src/data/service/default_profile_auth_port.dart';
import 'package:profile/src/data/service/default_profile_navigator.dart';
import 'package:profile/src/domain/port/profile_auth_port.dart';
import 'package:profile/src/domain/usecase/load_profile_use_case.dart';
import 'package:profile/src/domain/usecase/load_profile_stream_use_case.dart';
import 'package:profile/src/domain/usecase/apply_session_to_profile_use_case.dart';
import 'package:profile/src/data/event/session_completed_handler.dart';
import 'package:profile/src/data/repository/firebase_session_stats_change_repository.dart';
import 'package:profile/src/domain/repository/session_stats_change_repository.dart';
import 'package:profile/src/domain/usecase/update_profile_settings_use_case.dart';
import 'package:profile/src/domain/usecase/update_profile_use_case.dart';
import 'package:profile/src/data/datasource/firebase_profile_data_provider.dart';
import 'package:profile/src/data/datasource/profile_data_provider.dart';
import 'package:profile/src/data/repository/default_profile_repository.dart';
import 'package:profile/src/domain/repository/profile_repository.dart';
import 'package:profile/src/data/service/default_profile_public_api.dart';
import 'package:profile/src/domain/service/profile_stats_updater_service.dart';
import 'package:profile/src/domain/service/stats_audit_service.dart';
import 'package:profile/src/domain/repository/stats_audit_repository.dart';
import 'package:profile/src/data/repository/firebase_stats_audit_repository.dart';
import 'package:profile/src/domain/usecase/delete_profile_use_case.dart';
import 'package:profile/src/domain/usecase/reset_onboarding_use_case.dart';
import 'package:profile/src/presentation/viewmodel/delete_profile_cubit.dart';
import 'package:profile/src/public/viewmodel/profile_cubit.dart';
import 'package:profile/src/public/viewmodel/location_prompt_cubit.dart';
import 'package:profile/src/presentation/viewmodel/profile_edit_cubit.dart';
import 'package:profile/src/presentation/viewmodel/profile_image_picker_cubit.dart';
import 'package:profile/src/public/api/profile_public_api.dart';

extension ProfileModuleDependencyInjection on GetIt {
  void registerProfileModuleDependencies() {
    // Navigator
    registerLazySingleton<ProfileNavigator>(() => DefaultProfileNavigator(get<GoRouter>()));

    // Data providers
    registerLazySingleton<ProfileDataProvider>(
      () => FirebaseProfileDataProvider(get<FirebaseProvider>().firestore),
    );

    // Repositories
    registerLazySingleton<ProfileRepository>(
      () => DefaultProfileRepository(profileDataProvider: get<ProfileDataProvider>()),
    );

    registerLazySingleton<StatsAuditRepository>(
      () => FirebaseStatsAuditRepository(get<FirebaseProvider>().firestore),
    );

    registerLazySingleton<SessionStatsChangeRepository>(
      () => FirebaseSessionStatsChangeRepository(
        fireStore: get<FirebaseProvider>().firestore,
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    // Services
    registerLazySingleton<ProfileAuthPort>(() => DefaultProfileAuthPort(authApi: get<AuthPublicApi>()));
    registerLazySingleton<SafeImageDetectorFactory>(() => DefaultSafeImageDetectorFactory());
    registerLazySingleton<ProfileStatsReportUpdaterService>(() => ProfileStatsReportUpdaterService());
    registerLazySingleton<StatsAuditService>(
      () => StatsAuditService(
        repository: get<StatsAuditRepository>(),
        statsUpdater: get<ProfileStatsReportUpdaterService>(),
      ),
    );

    // Use cases
    registerLazySingleton(
      () => LoadProfileUseCase(
        profileRepository: get<ProfileRepository>(),
        profileStatsUpdater: get<ProfileStatsReportUpdaterService>(),
        statsAuditService: get<StatsAuditService>(),
      ),
    );

    registerLazySingleton(
      () => LoadProfileStreamUseCase(
        profileRepository: get<ProfileRepository>(),
        profileStatsUpdater: get<ProfileStatsReportUpdaterService>(),
        statsAuditService: get<StatsAuditService>(),
      ),
    );

    registerLazySingleton(
      () => ApplySessionToProfileUseCase(
        sessionStatsChangeRepository: get<SessionStatsChangeRepository>(),
        profileStatsReportUpdaterService: get<ProfileStatsReportUpdaterService>(),
        statsAuditService: get<StatsAuditService>(),
      ),
    );

    registerLazySingleton(
      () => UpdateProfileUseCase(
        profileRepository: get<ProfileRepository>(),
        storageRepository: get<StorageRepository>(),
      ),
    );

    registerLazySingleton(() => UpdateProfileSettingsUseCase(profileRepository: get<ProfileRepository>()));

    registerLazySingleton(
      () => ResetOnboardingUseCase(
        profileRepository: get<ProfileRepository>(),
        preferences: get<SharedPreferencesService>(),
      ),
    );

    registerLazySingleton(() => DeleteProfileUseCase(authPort: get<ProfileAuthPort>()));

    // Event handlers
    registerLazySingleton<SessionCompletedHandler>(
      () => SessionCompletedHandler(
        eventBus: get<AppEventBus>(),
        applySessionToProfileUseCase: get<ApplySessionToProfileUseCase>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    // View models
    registerFactory<ProfileEditCubit>(
      () => ProfileEditCubit(
        crashlyticsService: get<CrashlyticsService>(),
        loadProfileUseCase: get<LoadProfileUseCase>(),
        updateProfileUseCase: get<UpdateProfileUseCase>(),
        updateProfileSettingsUseCase: get<UpdateProfileSettingsUseCase>(),
      ),
    );

    registerFactory<ProfileImagePickerCubit>(
      () => ProfileImagePickerCubit(
        safeImageDetectorFactory: get<SafeImageDetectorFactory>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    registerFactory<LocationPromptCubit>(
      () => LocationPromptCubit(
        preferences: get<SharedPreferencesService>(),
        updateProfileUseCase: get<UpdateProfileUseCase>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    registerFactory<DeleteProfileCubit>(
      () => DeleteProfileCubit(
        deleteProfileUseCase: get<DeleteProfileUseCase>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    // Contract from core module
    registerFactory<ProfileCubit>(
      () => ProfileCubit(
        authPublicApi: get<AuthPublicApi>(),
        profilePublicApi: get<ProfilePublicApi>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    // API
    registerLazySingleton<ProfilePublicApi>(
      () => DefaultProfilePublicApi(
        loadProfileUseCase: get<LoadProfileUseCase>(),
        loadProfileStreamUseCase: get<LoadProfileStreamUseCase>(),
        sessionStatsChangeRepository: get<SessionStatsChangeRepository>(),
      ),
    );
  }

  /// Starts the profile bus handlers; call once at startup after registering dependencies.
  void startProfileEventHandlers() {
    get<SessionCompletedHandler>().start();
  }
}
