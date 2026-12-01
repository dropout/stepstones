// ignore_for_file: invalid_use_of_internal_member, missing_override_of_must_be_overridden
import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSoLoud extends Mock implements SoLoud {}

void main() {
  late MockSoLoud soloud;
  late SoundSourceCache cache;
  final bell = AudioSource(const SoundHash(10));

  setUpAll(() {
    registerFallbackValue(AudioSource(const SoundHash(99)));
    registerFallbackValue(LoadMode.memory);
  });

  setUp(() {
    soloud = MockSoLoud();
    cache = SoundSourceCache(soloud);
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.disposeSource(any())).thenAnswer((_) async {});
  });

  test('concurrent and later gets share one load', () async {
    final loading = Completer<AudioSource>();
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) => loading.future);

    final first = cache.get(Sound.smallBell);
    final second = cache.get(Sound.smallBell);
    loading.complete(bell);

    expect(await first, bell);
    expect(await second, bell);
    expect(await cache.get(Sound.smallBell), bell);
    verify(() => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode'))).called(1);
  });

  test('a failed load is retried on the next get', () async {
    var calls = 0;
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) async => ++calls == 1 ? throw Exception('load failed') : bell);

    await expectLater(cache.get(Sound.smallBell), throwsException);
    expect(await cache.get(Sound.smallBell), bell);
  });

  test('dispose frees loaded sources and forgets them', () async {
    when(
      () => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode')),
    ).thenAnswer((_) async => bell);

    await cache.get(Sound.smallBell);
    await cache.dispose();
    verify(() => soloud.disposeSource(bell)).called(1);

    await cache.get(Sound.smallBell);
    verify(() => soloud.loadAsset(Sound.smallBell.assetPath, mode: any(named: 'mode'))).called(2);
  });
}
