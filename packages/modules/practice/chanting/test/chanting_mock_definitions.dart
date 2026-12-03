import 'dart:io';

import 'package:chanting/src/audio/so_chanting_audio_resource_manager.dart';
import 'package:chanting/src/audio/so_chanting_playback_reporter.dart';
import 'package:chanting/src/data/datasource/chant_cache_data_provider.dart';
import 'package:chanting/src/domain/port/chanting_app_port.dart';
import 'package:chanting/src/domain/repository/chant_cache_data_repository.dart';
import 'package:chanting/src/domain/repository/chant_repository.dart';
import 'package:chanting/src/domain/service/chant_cache_services.dart';
import 'package:chanting/src/domain/service/chanting_audio_service.dart';
import 'package:chanting/src/domain/usecase/cache_chants_use_case.dart';
import 'package:chanting/src/domain/usecase/load_lyrics_use_case.dart';
import 'package:chanting/src/domain/usecase/start_chanting_use_case.dart';
import 'package:chanting/src/public/api/chanting_public_api.dart';
import 'package:core/core.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:mocktail/mocktail.dart';

// Public API
class MockChantingApi extends Mock implements ChantingPublicApi;

// Ports and core contracts
class MockChantingAppPort extends Mock implements ChantingAppPort;
class MockSessionNavigator extends Mock implements SessionNavigator;

// Repositories and data providers
class MockChantRepository extends Mock implements ChantRepository;
class MockChantCacheRepository extends Mock implements ChantCacheRepository;
class MockChantCacheDataProvider extends Mock implements ChantCacheDataProvider;
class MockStorageDataProvider extends Mock implements StorageDataProvider;

// Domain services
class MockChantingAudioService extends Mock implements ChantingAudioService;
class MockChantCacheValidationService extends Mock implements ChantCacheValidationService;
class MockChantCacheFileAccess extends Mock implements ChantCacheFileAccess;
class MockChantAssetDownloadService extends Mock implements ChantAssetDownloadService;
class MockChantLocalResourcesService extends Mock implements ChantLocalResourcesService;

// Use cases
class MockCacheChantsUseCase extends Mock implements CacheChantsUseCase;
class MockStartChantingUseCase extends Mock implements StartChantingUseCase;
class MockLoadLyricsUseCase extends Mock implements LoadLyricsUseCase;

// Audio
class MockSoLoud extends Mock implements SoLoud {
  @override
  void setInaudibleBehavior(SoundHandle handle, bool mustTick, bool kill) => throw UnimplementedError();
}

class MockAudioSource extends Mock implements AudioSource;
class MockSoChantingAudioResourceManager extends Mock implements SoChantingAudioResourceManager;
class MockSoChantingPlaybackReporter extends Mock implements SoChantingPlaybackReporter;

// dart:io
class MockHttpClient extends Mock implements HttpClient;
class MockHttpClientRequest extends Mock implements HttpClientRequest;
class MockHttpClientResponse extends Mock implements HttpClientResponse;
