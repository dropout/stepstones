import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'package:firebase_provider/firebase_provider.dart';
import 'package:core/core.dart';
import 'package:profile/profile.dart';

import 'data/event/session_completed_handler.dart';
import 'data/repository/firebase_session_repository.dart';
import 'data/service/default_session_app_port.dart';
import 'data/service/default_session_navigator.dart';
import 'data/service/default_session_public_api.dart';
import 'domain/repository/session_repository.dart';
import 'domain/port/session_app_port.dart';
import 'domain/usecase/record_completed_session_use_case.dart';
import 'presentation/viewmodel/session_completed/session_completed_cubit.dart';
import 'presentation/viewmodel/sessions/sessions_cubit.dart';
import 'public/api/session_public_api.dart';


extension SessionModuleDependencyInjection on GetIt {
  void registerSessionModuleDependencies() {

    // Navigator
    registerLazySingleton<SessionNavigator>(
      () => DefaultSessionNavigator(get<GoRouter>()),
    );

    // Repositories
    registerLazySingleton<SessionRepository>(() {
      return FirebaseSessionRepository(
        firestore: get<FirebaseProvider>().firestore,
      );
    });

    // Services
    registerLazySingleton<SessionAppPort>(() {
      return DefaultSessionAppPort(
        mindfulMinutesService: get<MindfulMinutesService>(),
      );
    });

    // Use Cases
    registerLazySingleton<RecordCompletedSessionUseCase>(
      () => RecordCompletedSessionUseCase(
        sessionRepository: get<SessionRepository>(),
        sessionAppPort: get<SessionAppPort>(),
      ),
    );

    // Event handlers
    registerLazySingleton<SessionCompletedHandler>(
      () => SessionCompletedHandler(
        eventBus: get<AppEventBus>(),
        recordCompletedSessionUseCase: get<RecordCompletedSessionUseCase>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );

    // ViewModels
    registerFactory<SessionCompletedCubit>(() {
      return SessionCompletedCubit(
        profilePublicApi: get<ProfilePublicApi>(),
        crashlyticsService: get<CrashlyticsService>(),
      );
    });

    registerFactory<SessionsCubit>(() {
      return SessionsCubit(
        sessionRepository: get<SessionRepository>(),
        crashlyticsService: get<CrashlyticsService>(),
      );
    });    

    // Public APIs
    registerLazySingleton<SessionPublicApi>(() {
      return DefaultSessionPublicApi(
        sessionRepository: get<SessionRepository>(),
      );
    });

  }

  /// Starts the session bus handlers; call once at startup after registering dependencies.
  void startSessionEventHandlers() {
    get<SessionCompletedHandler>().start();
  }
}
