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
  final sourceA = AudioSource(const SoundHash(10));
  final sourceB = AudioSource(const SoundHash(20));

  setUpAll(() {
    registerFallbackValue(AudioSource(const SoundHash(99)));
    registerFallbackValue(const SoundHandle(99));
    registerFallbackValue(Duration.zero);
  });

  setUp(() {
    soloud = MockSoLoud();
    service = SimpleAudioService(soloud: soloud);
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.getIsValidVoiceHandle(any())).thenReturn(true);
    when(() => soloud.disposeSource(any())).thenAnswer((_) async {});
    when(() => soloud.loadAsset(Sound.smallBell.assetPath)).thenAnswer((_) async => sourceA);
    when(() => soloud.loadAsset(Sound.triangle.assetPath)).thenAnswer((_) async => sourceB);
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
    when(() => soloud.loadAsset(Sound.smallBell.assetPath)).thenAnswer((_) => loading.future);

    final play = service.play(Sound.smallBell);
    await service.stop();
    loading.complete(sourceA);
    await play;

    verifyNever(() => soloud.play(any()));
    verify(() => soloud.disposeSource(sourceA)).called(1);
  });

  test('the replaced sound finishing does not report the new one as stopped', () async {
    final states = <bool>[];
    final sub = service.isPlayingStream.listen(states.add);

    await service.play(Sound.smallBell);
    await service.play(Sound.triangle);
    verify(() => soloud.fadeVolume(handleA, 0, defaultSoundFadeOut)).called(1);

    sourceA.allInstancesFinishedController.add(null);
    await Future<void>.delayed(Duration.zero);

    expect(states, [true, true]);
    verify(() => soloud.disposeSource(sourceA)).called(1);
    await sub.cancel();
  });
}
