// ignore_for_file: invalid_use_of_internal_member, missing_override_of_must_be_overridden

import 'dart:async';
import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:core/core.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:timer/src/audio/so_timer_audio_handler.dart';
import 'package:timer/src/public/model/timer_settings.dart';

class MockSoLoud extends Mock implements SoLoud {}

void main() {
  late MockSoLoud soloud;
  late SoTimerAudioHandler handler;
  const bellHandle = SoundHandle(1);
  final bellSource = AudioSource(const SoundHash(10));
  final bgSource = AudioSource(const SoundHash(20));

  Future<void> playBell() => handler.customAction(
    SoTimerHandlerCustomAction.playSound.name,
    {'sound': Sound.smallBell.name},
  );

  Future<void> stopSound() => handler.customAction(SoTimerHandlerCustomAction.stopSound.name);

  setUpAll(() {
    registerFallbackValue(AudioSource(const SoundHash(99)));
    registerFallbackValue(const SoundHandle(99));
    registerFallbackValue(Duration.zero);
    registerFallbackValue(LoadMode.memory);
  });

  setUp(() {
    soloud = MockSoLoud();
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.getIsValidVoiceHandle(any())).thenReturn(true);
    when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.started);
    when(() => soloud.startAudioDevice()).thenAnswer((_) async {});
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) async => bellSource);
    when(() => soloud.play(bellSource)).thenReturn(bellHandle);
    handler = SoTimerAudioHandler(
      soloud: soloud,
      sources: SoundSourceCache(soloud),
      temporaryDirectoryProvider: () async => Directory.systemTemp,
    );
  });

  test('stopSound fades out the playing cue', () async {
    await playBell();
    await stopSound();

    verify(() => soloud.fadeVolume(bellHandle, 0, defaultSoundFadeOut)).called(1);
    verify(() => soloud.scheduleStop(bellHandle, defaultSoundFadeOut)).called(1);
  });

  test('stopSound while the cue is loading prevents it from playing', () async {
    final loading = Completer<AudioSource>();
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) => loading.future);

    final play = playBell();
    await stopSound();
    loading.complete(bellSource);
    await play;

    verifyNever(() => soloud.play(bellSource));
  });

  test('stop during start setup keeps the session closed', () async {
    final loading = Completer<AudioSource>();
    when(
      () => soloud.loadAsset(Sound.none.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) => loading.future);

    final start = handler.customAction(
      SoTimerHandlerCustomAction.start.name,
      const TimerSettings().toJson(),
    );
    await Future<void>.delayed(Duration.zero);
    await handler.stop();
    loading.complete(bgSource);
    await start;

    verifyNever(() => soloud.play(bgSource, looping: any(named: 'looping')));
    expect(handler.playbackState.value.processingState, AudioProcessingState.idle);
    expect(handler.mediaItem.value, isNull);
  });

  test('play restarts an output device left stopped by an interruption', () async {
    when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.stopped);

    await handler.play();
    await handler.pause();

    verify(() => soloud.startAudioDevice()).called(1);
  });

  test('close leaves the shared sources loaded', () async {
    when(() => soloud.stop(any())).thenAnswer((_) async {});
    await playBell();
    handler.close();

    verifyNever(() => soloud.disposeSource(any()));
  });
}
