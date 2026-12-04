import 'package:get_it/get_it.dart';

import 'package:firebase_provider/firebase_provider.dart';
import 'package:core/core.dart';
import 'package:go_router/go_router.dart';
import 'package:social/src/data/service/default_social_navigator.dart';

import 'package:social/src/public/api/social_public_api.dart';
import 'package:social/src/data/datasource/firebase_presence_data_provider.dart';
import 'package:social/src/data/datasource/presence_data_provider.dart';
import 'package:social/src/data/repository/default_presence_repository.dart';
import 'package:social/src/domain/repository/presence_repository.dart';
import 'package:social/src/data/service/default_social_public_api.dart';
import 'package:social/src/data/service/default_social_app_port.dart';
import 'package:social/src/domain/port/social_app_port.dart';
import 'package:social/src/domain/usecase/query_presence_use_case.dart';
import 'package:social/src/domain/usecase/show_presence_use_case.dart';
import 'package:social/src/public/viewmodel/presence_cubit.dart';

extension SocialModuleDependencyInjection on GetIt {
  void registerSocialModuleDependencies() {

    // Navigator
    registerLazySingleton<SocialNavigator>(
      () => DefaultSocialNavigator(get<GoRouter>())
    );
    
    // Data Providers
    registerLazySingleton<PresenceDataProvider>(() =>
      FirebasePresenceDataProvider(get<FirebaseProvider>().firestore),
    );

    // Repositories
    registerLazySingleton<PresenceRepository>(
      () => DefaultPresenceRepository(
        presenceDataProvider: get<PresenceDataProvider>(),
      ),
    );

    // Ports
    registerLazySingleton<SocialAppPort>(
      () => DefaultSocialAppPort(remoteConfig: get<FirebaseProvider>().remoteConfig),
    );

    // Use Cases
    registerLazySingleton(
      () => ShowPresenceUseCase(
        presenceRepository: get<PresenceRepository>(),
        socialAppPort: get<SocialAppPort>(),
      ),
    );
    registerLazySingleton(
      () => QueryPresenceUseCase(
        presenceRepository: get<PresenceRepository>(),
      ),
    );

    // ViewModels
    registerFactory<PresenceCubit>(() {
      return PresenceCubit(
        queryPresenceDataUseCase: get<QueryPresenceUseCase>(),
        crashlyticsService: get<CrashlyticsService>(),
      );
    });

    // Public API
    registerLazySingleton<SocialPublicApi>(
      () => DefaultSocialPublicApi(
        presenceRepository: get<PresenceRepository>(),
        showPresenceUseCase: get<ShowPresenceUseCase>(),
      ),
    );


  }
}
