// ignore_for_file: invalid_use_of_internal_member, missing_override_of_must_be_overridden
import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSoLoud extends Mock implements SoLoud {}

void main() {
  late MockSoLoud soloud;
  late SimpleAudioService service;
  const handleA = SoundHandle(1);
  const handleB = SoundHandle(2);
  late AudioSource sourceA;
  late AudioSource sourceB;

  void finish(AudioSource source, SoundHandle handle) => source.soundEventsController.add((
    event: SoundEventType.handleIsNoMoreValid,
    sound: source,
    handle: handle,
  ));

  setUpAll(() {
    registerFallbackValue(AudioSource(const SoundHash(99)));
    registerFallbackValue(const SoundHandle(99));
    registerFallbackValue(Duration.zero);
    registerFallbackValue(LoadMode.memory);
  });

  setUp(() {
    soloud = MockSoLoud();
    sourceA = AudioSource(const SoundHash(10));
    sourceB = AudioSource(const SoundHash(20));
    service = SimpleAudioService(soloud: soloud, sources: SoundSourceCache(soloud));
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.getIsValidVoiceHandle(any())).thenReturn(true);
    when(() => soloud.disposeSource(any())).thenAnswer((_) async {});
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) async => sourceA);
    when(
      () => soloud.loadAsset(Sound.triangle.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) async => sourceB);
    when(() => soloud.play(sourceA)).thenReturn(handleA);
    when(() => soloud.play(sourceB)).thenReturn(handleB);
  });

  test('stop fades out the playing sound and reports not playing', () async {
    final states = <bool>[];
    final sub = service.isPlayingStream.listen(states.add);

    await service.play(Sound.smallBell);
    await service.stop();
    await Future<void>.delayed(Duration.zero);

    verify(() => soloud.fadeVolume(handleA, 0, defaultSoundFadeOut)).called(1);
    verify(() => soloud.scheduleStop(handleA, defaultSoundFadeOut)).called(1);
    verifyNever(() => soloud.stop(any()));
    expect(states, [true, false]);
    await sub.cancel();
  });

  test('stop while the asset is loading prevents playback', () async {
    final loading = Completer<AudioSource>();
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) => loading.future);

    final play = service.play(Sound.smallBell);
    await service.stop();
    loading.complete(sourceA);
    await play;

    verifyNever(() => soloud.play(any()));
  });

  test('the replaced sound finishing does not report the new one as stopped', () async {
    final states = <bool>[];
    final sub = service.isPlayingStream.listen(states.add);

    await service.play(Sound.smallBell);
    await service.play(Sound.triangle);
    verify(() => soloud.fadeVolume(handleA, 0, defaultSoundFadeOut)).called(1);

    finish(sourceA, handleA);
    await Future<void>.delayed(Duration.zero);

    expect(states, [true, true]);
    await sub.cancel();
  });

  test('the playing sound finishing reports not playing', () async {
    final states = <bool>[];
    final sub = service.isPlayingStream.listen(states.add);

    await service.play(Sound.smallBell);
    finish(sourceA, handleA);
    await Future<void>.delayed(Duration.zero);

    expect(states, [true, false]);
    await sub.cancel();
  });

  test('replaying a sound reuses its source and never disposes it', () async {
    await service.play(Sound.smallBell);
    finish(sourceA, handleA);
    await Future<void>.delayed(Duration.zero);
    await service.play(Sound.smallBell);

    verify(() => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode'))).called(1);
    verifyNever(() => soloud.disposeSource(any()));
  });
}
