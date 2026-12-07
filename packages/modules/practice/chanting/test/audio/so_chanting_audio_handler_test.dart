import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:chanting/src/audio/so_chanting_audio_handler.dart';
import 'package:chanting/src/audio/so_chanting_audio_resource_manager.dart';
import 'package:chanting/src/audio/so_chanting_playlist_manager.dart';
import 'package:chanting/src/data/mapper/chant_local_resources_mapper.dart';
import 'package:chanting/src/domain/entity/chant_local_resources_entity.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../chanting_mock_definitions.dart';
import '../support/cache_fixtures.dart';

class FailingPlaylistManager extends SoChantingPlaylistManager {
  final Object error;
  final StackTrace stackTrace;

  FailingPlaylistManager(this.error, this.stackTrace);

  @override
  Future<void> setup(List<SoChantingPlaylistEntry> entries) async {
    Error.throwWithStackTrace(error, stackTrace);
  }
}

class FakeAssetBundle extends CachingAssetBundle {
  final List<int>? bytes;

  FakeAssetBundle([this.bytes]);

  @override
  Future<ByteData> load(String key) async {
    final data = bytes;
    if (data == null) throw StateError('Unable to load asset: $key');
    return ByteData.sublistView(Uint8List.fromList(data));
  }
}

void main() {
  late MockSoLoud soloud;
  late Directory tempDirectory;
  late MockSoChantingPlaybackReporter reporter;

  setUpAll(() => registerFallbackValue(MockAudioSource()));

  setUp(() {
    soloud = MockSoLoud();
    reporter = MockSoChantingPlaybackReporter();
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.started);
    when(() => soloud.startAudioDevice()).thenAnswer((_) async {});
    when(() => reporter.stop()).thenReturn(null);
  });

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp('chant-artwork-test');
    addTearDown(() => tempDirectory.delete(recursive: true));
  });

  SoLoudChantingAudioHandler handler({
    SoChantingPlaylistManager? playlist,
    SoChantingAudioResourceManager? resources,
    AssetBundle? assetBundle,
  }) => SoLoudChantingAudioHandler(
    soloud: soloud,
    audioResourceManager: resources ?? MockSoChantingAudioResourceManager(),
    playlistManager: playlist ?? SoChantingPlaylistManager(),
    playbackReporter: reporter,
    assetBundle: assetBundle ?? FakeAssetBundle([7]),
    temporaryDirectoryProvider: () async => tempDirectory,
  );

  Map<String, dynamic> extrasFor(String path, {String? coverPath}) {
    final resource = ChantLocalResourcesEntity(
      chant: chantFixture('chant'),
      audioLocalPath: path,
      lyricsLocalPath: '$path.lyrics',
      audioVersion: 2,
      lyricsVersion: 2,
      coverLocalPath: coverPath,
    );
    return {
      'resources': jsonEncode([resource.toApi()]),
    };
  }

  const action = 'setup';

  test('valid and empty resource lists preserve setup behavior', () async {
    final directory = await Directory.systemTemp.createTemp('chant-audio-test');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/chant.audio');
    await file.writeAsBytes([1]);
    final audioHandler = handler();
    addTearDown(audioHandler.close);

    expect(await audioHandler.customAction(action, extrasFor(file.path)), const Duration(minutes: 1));
    expect(audioHandler.mediaItem.value?.id, 'chant');
    expect(await audioHandler.customAction(action, {'resources': '[]'}), Duration.zero);
    expect(await audioHandler.customAction(action, {}), Duration.zero);
  });

  test('invalid payloads are argument errors without exposing extras', () async {
    final audioHandler = handler();
    addTearDown(audioHandler.close);
    for (final extras in [
      null,
      {'resources': 4},
      {'resources': 'secret malformed json'},
      {'resources': '{}'},
      {'resources': '[{}]'},
    ]) {
      await expectLater(
        audioHandler.customAction(action, extras),
        throwsA(
          isA<ArgumentError>().having(
            (error) => error.toString(),
            'message',
            allOf(contains('Invalid extras'), isNot(contains('secret'))),
          ),
        ),
      );
    }
  });

  test('missing audio file retains its filesystem error', () async {
    final directory = await Directory.systemTemp.createTemp('chant-audio-test');
    addTearDown(() => directory.delete(recursive: true));
    final path = '${directory.path}/missing.audio';
    final audioHandler = handler();
    addTearDown(audioHandler.close);

    await expectLater(
      audioHandler.customAction(action, extrasFor(path)),
      throwsA(isA<FileSystemException>().having((error) => error.path, 'path', path)),
    );
  });

  test('playlist failure preserves the original error and stack trace', () async {
    final directory = await Directory.systemTemp.createTemp('chant-audio-test');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/chant.audio');
    await file.writeAsBytes([1]);
    final error = StateError('playlist failure');
    final stackTrace = StackTrace.fromString('playlist setup stack');
    final audioHandler = handler(playlist: FailingPlaylistManager(error, stackTrace));
    addTearDown(audioHandler.close);

    try {
      await audioHandler.customAction(action, extrasFor(file.path));
      fail('Expected playlist setup to fail');
    } catch (caught, stack) {
      expect(caught, same(error));
      expect(stack.toString(), stackTrace.toString());
    }
  });

  group('stop() while starting', () {
    late Directory directory;
    late String audioPath;
    late MockSoChantingAudioResourceManager resources;

    setUp(() async {
      directory = await Directory.systemTemp.createTemp('chant-audio-test');
      audioPath = '${directory.path}/chant.audio';
      await File(audioPath).writeAsBytes([1]);
      resources = MockSoChantingAudioResourceManager();
      when(() => resources.isLoaded).thenReturn(false);
      when(() => resources.invalidate()).thenAnswer((_) async {});
    });

    tearDown(() => directory.delete(recursive: true));

    test('discards a setup that was still running', () async {
      final audioHandler = handler(resources: resources);
      addTearDown(audioHandler.close);

      final pendingSetup = audioHandler.customAction(action, extrasFor(audioPath));
      await audioHandler.stop();

      expect(await pendingSetup, Duration.zero);
      expect(audioHandler.mediaItem.value, isNull);
      await audioHandler.play();
      verifyNever(() => resources.load(any()));
    });

    test('does not start a track that was still loading', () async {
      final load = Completer<AudioSource?>();
      when(() => resources.load(audioPath)).thenAnswer((_) => load.future);
      final audioHandler = handler(resources: resources);
      addTearDown(audioHandler.close);
      await audioHandler.customAction(action, extrasFor(audioPath));

      final pendingPlay = audioHandler.play();
      await audioHandler.stop();
      load.complete(MockAudioSource());
      await pendingPlay;

      verifyNever(() => soloud.play(any()));
    });
  });

  group('after an interruption', () {
    late Directory directory;
    late String audioPath;
    late MockSoChantingAudioResourceManager resources;

    setUp(() async {
      directory = await Directory.systemTemp.createTemp('chant-audio-test');
      audioPath = '${directory.path}/chant.audio';
      await File(audioPath).writeAsBytes([1]);
      resources = MockSoChantingAudioResourceManager();
      when(() => resources.invalidate()).thenAnswer((_) async {});
      when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.stopped);
    });

    tearDown(() => directory.delete(recursive: true));

    test('play restarts the output device before resuming', () async {
      const voice = SoundHandle(1);
      final source = MockAudioSource();
      when(() => resources.isLoaded).thenReturn(false);
      when(() => resources.load(audioPath)).thenAnswer((_) async => source);
      when(() => source.allInstancesFinished).thenAnswer((_) => const Stream.empty());
      when(() => soloud.play(source)).thenReturn(voice);
      when(() => reporter.emitLoading()).thenReturn(null);
      when(() => soloud.getIsValidVoiceHandle(voice)).thenReturn(true);
      when(() => soloud.stop(voice)).thenAnswer((_) async {});
      when(() => reporter.start()).thenReturn(null);
      when(() => reporter.emitCurrentState()).thenReturn(null);
      final audioHandler = handler(resources: resources);
      addTearDown(audioHandler.close);
      await audioHandler.customAction(action, extrasFor(audioPath));

      await audioHandler.play();

      verifyInOrder([() => soloud.startAudioDevice(), () => soloud.play(source)]);
    });

    test('a stop during the device start still wins', () async {
      final starting = Completer<void>();
      when(() => soloud.startAudioDevice()).thenAnswer((_) => starting.future);
      when(() => resources.isLoaded).thenReturn(false);
      final audioHandler = handler(resources: resources);
      addTearDown(audioHandler.close);
      await audioHandler.customAction(action, extrasFor(audioPath));

      final pendingPlay = audioHandler.play();
      await audioHandler.stop();
      starting.complete();
      await pendingPlay;

      verifyNever(() => resources.load(any()));
      verifyNever(() => soloud.play(any()));
    });
  });

  group('lock screen artwork', () {
    late File audio;

    setUp(() async {
      audio = File('${tempDirectory.path}/chant.audio');
      await audio.writeAsBytes([1]);
    });

    test('uses the cached chant cover', () async {
      final cover = File('${tempDirectory.path}/cover.jpg');
      await cover.writeAsBytes([1]);
      final audioHandler = handler();
      addTearDown(audioHandler.close);

      await audioHandler.customAction(action, extrasFor(audio.path, coverPath: cover.path));

      expect(audioHandler.mediaItem.value?.artUri, Uri.file(cover.path));
      expect(audioHandler.mediaItem.value?.artist, isNotEmpty);
      expect(audioHandler.mediaItem.value?.album, isNotEmpty);
    });

    test('falls back to the bundled artwork when the cover is not cached', () async {
      final audioHandler = handler();
      addTearDown(audioHandler.close);

      await audioHandler.customAction(action, extrasFor(audio.path));

      final artUri = audioHandler.mediaItem.value?.artUri;
      expect(artUri, Uri.file('${tempDirectory.path}/chanting_session_artwork.jpg'));
      expect(await File.fromUri(artUri!).readAsBytes(), [7]);
    });

    test('falls back to the bundled artwork when the cover file is gone', () async {
      final audioHandler = handler();
      addTearDown(audioHandler.close);

      await audioHandler.customAction(action, extrasFor(audio.path, coverPath: '${tempDirectory.path}/missing.jpg'));

      expect(audioHandler.mediaItem.value?.artUri, Uri.file('${tempDirectory.path}/chanting_session_artwork.jpg'));
    });

    test('plays without artwork when the bundled artwork cannot be loaded', () async {
      final audioHandler = handler(assetBundle: FakeAssetBundle());
      addTearDown(audioHandler.close);

      expect(await audioHandler.customAction(action, extrasFor(audio.path)), const Duration(minutes: 1));
      expect(audioHandler.mediaItem.value?.artUri, isNull);
    });
  });
}
