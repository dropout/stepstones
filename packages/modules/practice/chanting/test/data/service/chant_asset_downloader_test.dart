import 'dart:async';
import 'dart:io';

import 'package:chanting/src/data/service/chant_asset_downloader.dart';
import 'package:chanting/src/data/service/chant_cache_file_system.dart';
import 'package:chanting/src/data/service/chant_local_resource_resolver.dart';
import 'package:chanting/src/domain/entity/cache_validation_result_entity.dart';
import 'package:chanting/src/domain/entity/chant_cache_entity.dart';
import 'package:chanting/src/domain/enum/cache_download_state.dart';
import 'package:chant_schema/chant_schema.dart';
import 'package:chanting/src/domain/service/chant_cache_validator.dart';
import 'package:chanting/src/domain/usecase/cache_chants_use_case.dart';
import 'package:firebase_provider/firebase_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../chanting_mock_definitions.dart';
import '../../support/cache_fixtures.dart';

class FakeSnapshot extends Fake implements TaskSnapshot {
  @override
  TaskState state = TaskState.running;
  @override
  int totalBytes = 3;
  @override
  int bytesTransferred = 0;
}

class FakeDownloadTask extends Fake implements DownloadTask {
  final FakeSnapshot currentSnapshot = FakeSnapshot();
  final Completer<TaskSnapshot> completion = Completer<TaskSnapshot>();
  final Completer<void> listening = Completer<void>();
  late final StreamController<TaskSnapshot> events = StreamController<TaskSnapshot>.broadcast(
    onListen: () => listening.complete(),
  );

  @override
  TaskSnapshot get snapshot => currentSnapshot;

  @override
  Stream<TaskSnapshot> get snapshotEvents => events.stream;

  @override
  Future<T> then<T>(FutureOr<T> Function(TaskSnapshot) onValue, {Function? onError}) =>
      completion.future.then(onValue, onError: onError);

  @override
  Future<bool> cancel() async {
    currentSnapshot.state = TaskState.canceled;
    if (!completion.isCompleted) completion.completeError(StateError('cancelled'));
    return true;
  }

  void succeed() {
    currentSnapshot.state = TaskState.success;
    currentSnapshot.bytesTransferred = 3;
    events.add(currentSnapshot);
    completion.complete(currentSnapshot);
  }
}

void main() {
  test('replacement receives existing entry, removes old file and retains its metadata', () async {
    final directory = await Directory.systemTemp.createTemp('chant-cache-test');
    addTearDown(() => directory.delete(recursive: true));
    final oldFile = File('${directory.path}/old.mp3');
    await oldFile.writeAsString('old');
    final chant = chantFixture('chant');
    final oldEntry = cacheEntryFixture('chant', ChantAssetType.audio, oldFile.path);
    final lyricsEntry = cacheEntryFixture('chant', ChantAssetType.lyrics, '${directory.path}/lyrics.ass', version: 2);
    await File(lyricsEntry.localFilePath).writeAsString('abc');
    final coverEntry = cacheEntryFixture('chant', ChantAssetType.cover, '${directory.path}/cover.jpg');
    await File(coverEntry.localFilePath).create();
    final repository = MockChantCacheRepository();
    final storage = MockStorageDataProvider();
    final task = FakeDownloadTask();
    addTearDown(task.events.close);
    registerFallbackValue(oldEntry);
    final writes = <ChantCacheEntity>[];
    when(() => repository.ensureCacheDirectories()).thenAnswer((_) async {});
    when(() => repository.readEntry('chant', ChantAssetType.audio)).thenAnswer((_) async => oldEntry);
    when(() => repository.readEntry('chant', ChantAssetType.lyrics)).thenAnswer((_) async => lyricsEntry);
    when(() => repository.readEntry('chant', ChantAssetType.cover)).thenAnswer((_) async => coverEntry);
    when(() => repository.upsertEntry(any())).thenAnswer((invocation) async {
      writes.add(invocation.positionalArguments.single as ChantCacheEntity);
    });
    when(
      () => storage.downloadFile(
        storagePath: any(named: 'storagePath'),
        destinationPath: any(named: 'destinationPath'),
      ),
    ).thenAnswer((invocation) async {
      final path = invocation.namedArguments[#destinationPath] as String;
      await File(path).writeAsString('abc');
      return task;
    });

    final fileSystem = ChantCacheFileSystem(documentsDirectoryProvider: () async => directory);
    final useCase = CacheChantsUseCase(
      chantCacheRepo: repository,
      chantCacheValidator: ChantCacheValidator(chantCacheRepo: repository, fileAccess: fileSystem),
      chantAssetDownloader: ChantAssetDownloader(
        chantCacheRepo: repository,
        chantCacheFileSystem: fileSystem,
        storageDataProvider: storage,
      ),
      localResourceResolver: ChantLocalResourceResolver(chantCacheFileSystem: fileSystem),
    );

    final progress = useCase.execute(['chant'], [chant]).toList();
    await task.listening.future;
    task.succeed();
    final events = await progress;

    expect(await oldFile.exists(), isFalse);
    final audioWrites = writes.where((entry) => entry.assetType == ChantAssetType.audio).toList();
    expect(audioWrites, hasLength(2));
    expect(audioWrites.first.failureCount, 3);
    expect(audioWrites.first.createdAtEpochMs, 42);
    expect(audioWrites.first.downloadState, CacheDownloadState.downloading);
    expect(audioWrites.last.downloadState, CacheDownloadState.complete);
    expect(audioWrites.last.isValid, isTrue);
    expect(events.last.progress, 1);
    expect(events.last.results.single.localResources.audioLocalPath, audioWrites.last.localFilePath);
  });

  test('validation failure is propagated and marks the cache entry as failed', () async {
    final directory = await Directory.systemTemp.createTemp('chant-cache-test');
    addTearDown(() => directory.delete(recursive: true));
    final repository = MockChantCacheRepository();
    final storage = MockStorageDataProvider();
    final task = FakeDownloadTask();
    addTearDown(task.events.close);
    final chant = chantFixture('chant');
    late String destinationPath;
    registerFallbackValue(cacheEntryFixture('chant', ChantAssetType.audio, '/old'));
    registerFallbackValue(ChantAssetType.audio);
    registerFallbackValue(CacheDownloadState.failed);
    when(() => repository.upsertEntry(any())).thenAnswer((_) async {});
    when(
      () => repository.markState(
        contentId: any(named: 'contentId'),
        assetType: any(named: 'assetType'),
        state: any(named: 'state'),
        lastError: any(named: 'lastError'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => storage.downloadFile(
        storagePath: any(named: 'storagePath'),
        destinationPath: any(named: 'destinationPath'),
      ),
    ).thenAnswer((invocation) async {
      destinationPath = invocation.namedArguments[#destinationPath] as String;
      await File(destinationPath).writeAsString('bad');
      return task;
    });
    final downloader = ChantAssetDownloader(
      chantCacheRepo: repository,
      chantCacheFileSystem: ChantCacheFileSystem(documentsDirectoryProvider: () async => directory),
      storageDataProvider: storage,
    );
    final progress = downloader.download([
      CacheValidationResultEntity(
        chant: chant,
        isAudioCacheValid: false,
        isLyricsCacheValid: true,
        isCoverCacheValid: true,
      ),
    ]).toList();
    await task.listening.future;
    task.succeed();

    await expectLater(progress, throwsA(isA<FileSystemException>()));
    expect(await File(destinationPath).exists(), isFalse);
    verify(
      () => repository.markState(
        contentId: 'chant',
        assetType: ChantAssetType.audio,
        state: CacheDownloadState.failed,
        lastError: any(named: 'lastError', that: contains('hash mismatch')),
      ),
    ).called(1);
  });

  test('a failed download cancels other transfers and records both failures', () async {
    final directory = await Directory.systemTemp.createTemp('chant-cache-test');
    addTearDown(() => directory.delete(recursive: true));
    final repository = MockChantCacheRepository();
    final storage = MockStorageDataProvider();
    final audio = FakeDownloadTask();
    final lyrics = FakeDownloadTask();
    addTearDown(audio.events.close);
    addTearDown(lyrics.events.close);
    registerFallbackValue(cacheEntryFixture('chant', ChantAssetType.audio, '/old'));
    registerFallbackValue(ChantAssetType.audio);
    registerFallbackValue(CacheDownloadState.failed);
    when(() => repository.upsertEntry(any())).thenAnswer((_) async {});
    when(
      () => repository.markState(
        contentId: any(named: 'contentId'),
        assetType: any(named: 'assetType'),
        state: any(named: 'state'),
        lastError: any(named: 'lastError'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => storage.downloadFile(
        storagePath: any(named: 'storagePath'),
        destinationPath: any(named: 'destinationPath'),
      ),
    ).thenAnswer((invocation) async {
      final path = invocation.namedArguments[#destinationPath] as String;
      return path.endsWith('.mp3') ? audio : lyrics;
    });
    final downloader = ChantAssetDownloader(
      chantCacheRepo: repository,
      chantCacheFileSystem: ChantCacheFileSystem(documentsDirectoryProvider: () async => directory),
      storageDataProvider: storage,
    );
    final progress = downloader.download([
      CacheValidationResultEntity(
        chant: chantFixture('chant'),
        isAudioCacheValid: false,
        isLyricsCacheValid: false,
        isCoverCacheValid: true,
      ),
    ]).toList();
    final assertion = expectLater(progress, throwsA(isA<StateError>()));
    await Future.wait([audio.listening.future, lyrics.listening.future]);
    audio.currentSnapshot.state = TaskState.error;
    audio.completion.completeError(StateError('download failed'));
    await assertion;

    expect(lyrics.currentSnapshot.state, TaskState.canceled);
    verify(
      () => repository.markState(
        contentId: 'chant',
        assetType: ChantAssetType.audio,
        state: CacheDownloadState.failed,
        lastError: any(named: 'lastError'),
      ),
    ).called(1);
    verify(
      () => repository.markState(
        contentId: 'chant',
        assetType: ChantAssetType.lyrics,
        state: CacheDownloadState.failed,
        lastError: any(named: 'lastError'),
      ),
    ).called(1);
  });

  test('a failure starting a later transfer cancels and records the earlier one', () async {
    final directory = await Directory.systemTemp.createTemp('chant-cache-test');
    addTearDown(() => directory.delete(recursive: true));
    final repository = MockChantCacheRepository();
    final storage = MockStorageDataProvider();
    final audio = FakeDownloadTask();
    addTearDown(audio.events.close);
    registerFallbackValue(cacheEntryFixture('chant', ChantAssetType.audio, '/old'));
    registerFallbackValue(ChantAssetType.audio);
    registerFallbackValue(CacheDownloadState.failed);
    when(() => repository.upsertEntry(any())).thenAnswer((_) async {});
    when(
      () => repository.markState(
        contentId: any(named: 'contentId'),
        assetType: any(named: 'assetType'),
        state: any(named: 'state'),
        lastError: any(named: 'lastError'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => storage.downloadFile(
        storagePath: any(named: 'storagePath'),
        destinationPath: any(named: 'destinationPath'),
      ),
    ).thenAnswer((invocation) async {
      final path = invocation.namedArguments[#destinationPath] as String;
      if (path.endsWith('.ass')) throw StateError('could not start lyrics');
      return audio;
    });
    final downloader = ChantAssetDownloader(
      chantCacheRepo: repository,
      chantCacheFileSystem: ChantCacheFileSystem(documentsDirectoryProvider: () async => directory),
      storageDataProvider: storage,
    );

    await expectLater(
      downloader.download([
        CacheValidationResultEntity(
          chant: chantFixture('chant'),
          isAudioCacheValid: false,
          isLyricsCacheValid: false,
          isCoverCacheValid: true,
        ),
      ]),
      emitsError(isA<StateError>()),
    );

    expect(audio.currentSnapshot.state, TaskState.canceled);
    verify(
      () => repository.markState(
        contentId: 'chant',
        assetType: ChantAssetType.audio,
        state: CacheDownloadState.failed,
        lastError: any(named: 'lastError'),
      ),
    ).called(1);
    verify(
      () => repository.markState(
        contentId: 'chant',
        assetType: ChantAssetType.lyrics,
        state: CacheDownloadState.failed,
        lastError: any(named: 'lastError'),
      ),
    ).called(1);
  });

  test('cancelling the stream cancels the transfer and removes the partial file', () async {
    final directory = await Directory.systemTemp.createTemp('chant-cache-test');
    addTearDown(() => directory.delete(recursive: true));
    final repository = MockChantCacheRepository();
    final storage = MockStorageDataProvider();
    final task = FakeDownloadTask();
    addTearDown(task.events.close);
    registerFallbackValue(cacheEntryFixture('chant', ChantAssetType.audio, '/old'));
    registerFallbackValue(ChantAssetType.audio);
    registerFallbackValue(CacheDownloadState.failed);
    when(() => repository.upsertEntry(any())).thenAnswer((_) async {});
    when(
      () => repository.markState(
        contentId: any(named: 'contentId'),
        assetType: any(named: 'assetType'),
        state: any(named: 'state'),
        lastError: any(named: 'lastError'),
      ),
    ).thenAnswer((_) async {});
    late String path;
    when(
      () => storage.downloadFile(
        storagePath: any(named: 'storagePath'),
        destinationPath: any(named: 'destinationPath'),
      ),
    ).thenAnswer((invocation) async {
      path = invocation.namedArguments[#destinationPath] as String;
      await File(path).writeAsString('partial');
      return task;
    });
    final downloader = ChantAssetDownloader(
      chantCacheRepo: repository,
      chantCacheFileSystem: ChantCacheFileSystem(documentsDirectoryProvider: () async => directory),
      storageDataProvider: storage,
    );
    final subscription = downloader
        .download([
          CacheValidationResultEntity(
            chant: chantFixture('chant'),
            isAudioCacheValid: false,
            isLyricsCacheValid: true,
            isCoverCacheValid: true,
          ),
        ])
        .listen((_) {});
    await task.listening.future;
    await subscription.cancel();

    expect(task.currentSnapshot.state, TaskState.canceled);
    expect(await File(path).exists(), isFalse);
    verify(
      () => repository.markState(
        contentId: 'chant',
        assetType: ChantAssetType.audio,
        state: CacheDownloadState.failed,
        lastError: any(named: 'lastError'),
      ),
    ).called(1);
  });

  group('cover', () {
    late Directory directory;
    late MockChantCacheRepository repository;
    late MockStorageDataProvider storage;
    late FakeDownloadTask audio;
    late FakeDownloadTask cover;
    late ChantAssetDownloader downloader;

    setUp(() async {
      directory = await Directory.systemTemp.createTemp('chant-cache-test');
      repository = MockChantCacheRepository();
      storage = MockStorageDataProvider();
      audio = FakeDownloadTask();
      cover = FakeDownloadTask();
      addTearDown(() => directory.delete(recursive: true));
      addTearDown(audio.events.close);
      addTearDown(cover.events.close);
      registerFallbackValue(cacheEntryFixture('chant', ChantAssetType.audio, '/old'));
      registerFallbackValue(ChantAssetType.audio);
      registerFallbackValue(CacheDownloadState.failed);
      when(() => repository.upsertEntry(any())).thenAnswer((_) async {});
      when(
        () => repository.markState(
          contentId: any(named: 'contentId'),
          assetType: any(named: 'assetType'),
          state: any(named: 'state'),
          lastError: any(named: 'lastError'),
        ),
      ).thenAnswer((_) async {});
      downloader = ChantAssetDownloader(
        chantCacheRepo: repository,
        chantCacheFileSystem: ChantCacheFileSystem(documentsDirectoryProvider: () async => directory),
        storageDataProvider: storage,
      );
    });

    void stubDownloads({bool coverStartFails = false}) {
      when(
        () => storage.downloadFile(
          storagePath: any(named: 'storagePath'),
          destinationPath: any(named: 'destinationPath'),
        ),
      ).thenAnswer((invocation) async {
        final path = invocation.namedArguments[#destinationPath] as String;
        if (path.endsWith('.jpg')) {
          if (coverStartFails) throw StateError('could not start cover');
          await File(path).writeAsString('abc');
          return cover;
        }
        await File(path).writeAsString('abc');
        return audio;
      });
    }

    test('a failed cover download does not fail the run or count as a task', () async {
      stubDownloads();
      final progress = downloader.download([
        CacheValidationResultEntity(chant: chantFixture('chant'), isAudioCacheValid: false, isLyricsCacheValid: true),
      ]).toList();
      await audio.listening.future;
      cover.currentSnapshot.state = TaskState.error;
      cover.completion.completeError(StateError('cover failed'));
      audio.succeed();

      final events = await progress;

      expect(events.last.totalTasks, 1);
      expect(events.last.completedTasks, 1);
      verify(
        () => repository.markState(
          contentId: 'chant',
          assetType: ChantAssetType.cover,
          state: CacheDownloadState.failed,
          lastError: any(named: 'lastError'),
        ),
      ).called(1);
    });

    test('a cover that cannot start is skipped', () async {
      stubDownloads(coverStartFails: true);
      final progress = downloader.download([
        CacheValidationResultEntity(chant: chantFixture('chant'), isAudioCacheValid: false, isLyricsCacheValid: true),
      ]).toList();
      await audio.listening.future;
      audio.succeed();

      final events = await progress;

      expect(events.last.completedTasks, events.last.totalTasks);
    });

    test('a cover-only run whose cover cannot start still completes', () async {
      stubDownloads(coverStartFails: true);

      final events = await downloader.download([
        CacheValidationResultEntity(chant: chantFixture('chant'), isAudioCacheValid: true, isLyricsCacheValid: true),
      ]).toList();

      expect(events.single.totalTasks, 0);
      expect(events.single.completedTasks, 0);
    });

    test('an empty request is rejected', () async {
      await expectLater(downloader.download([]), emitsError(isA<StateError>()));
    });

    test('a cover-only run completes with no required tasks and stores the cover', () async {
      stubDownloads();
      final writes = <ChantCacheEntity>[];
      when(() => repository.upsertEntry(any())).thenAnswer((invocation) async {
        writes.add(invocation.positionalArguments.single as ChantCacheEntity);
      });
      final base = chantFixture('chant');
      final chant = base.copyWith(
        metaData: base.metaData.copyWith(coverSha256: base.metaData.audioSha256, coverBytes: 3),
      );
      final progress = downloader.download([
        CacheValidationResultEntity(chant: chant, isAudioCacheValid: true, isLyricsCacheValid: true),
      ]).toList();
      await pumpEventQueue();
      cover.succeed();

      final events = await progress;

      expect(events.single.totalTasks, 0);
      expect(events.single.completedTasks, 0);
      expect(writes.last.assetType, ChantAssetType.cover);
      expect(writes.last.isValid, isTrue);
    });
  });
}
