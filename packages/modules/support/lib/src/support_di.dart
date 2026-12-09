import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:support/src/data/service/default_support_navigator.dart';
import 'package:support/src/data/service/default_support_auth_port.dart';
import 'package:support/src/data/service/revenue_cat_client.dart';
import 'package:support/src/data/service/revenue_cat_support_store_service.dart';
import 'package:support/src/domain/port/support_auth_port.dart';
import 'package:support/src/domain/service/support_account_sync_manager.dart';
import 'package:support/src/domain/service/support_store_service.dart';
import 'package:support/src/presentation/viewmodel/support_cubit.dart';
import 'package:support/src/public/support_config.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

extension SupportDependencyInjection on GetIt {
  void registerSupportModuleDependencies(SupportConfig config) {
    // Navigator
    registerLazySingleton<SupportNavigator>(() => DefaultSupportNavigator(get<GoRouter>()));

    // Services
    registerLazySingleton<SupportAuthPort>(() => DefaultSupportAuthPort(authApi: get<AuthPublicApi>()));
    registerLazySingleton<RevenueCatSupportStoreService>(
      () => RevenueCatSupportStoreService(
        client: const RevenueCatClient(),
        config: config,
        platform: defaultTargetPlatform,
        crashlyticsService: get<CrashlyticsService>(),
      ),
      dispose: (service) => service.dispose(),
    );
    registerLazySingleton<SupportStoreService>(() => get<RevenueCatSupportStoreService>());
    registerLazySingleton<SupportAccountSyncManager>(
      () => SupportAccountSyncManager(
        authPort: get<SupportAuthPort>(),
        storeService: get<SupportStoreService>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
      dispose: (manager) => manager.stop(),
    );

    // Cubits
    registerFactory<SupportCubit>(
      () => SupportCubit(
        storeService: get<SupportStoreService>(),
        crashlyticsService: get<CrashlyticsService>(),
      ),
    );
  }

  /// Configures the store SDK and links it to the signed-in account; call once after registration.
  Future<void> startSupportModule() async {
    await get<RevenueCatSupportStoreService>().initialize();
    get<SupportAccountSyncManager>().start();
  }
}
