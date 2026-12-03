import 'dart:async';

import 'package:chanting/src/domain/entity/caching_progress_entity.dart';
import 'package:chanting/src/domain/entity/chant_local_resources_entity.dart';
import 'package:chanting/src/domain/exception/chants_unavailable_offline_exception.dart';
import 'package:chanting/src/domain/usecase/start_chanting_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../chanting_mock_definitions.dart';
import '../../support/cache_fixtures.dart';

bool notCancelled() => false;

void main() {
  test('stops, caches, sets up and plays before showing presence', () async {
    final chant = chantFixture('chant');
    final resources = ChantLocalResourcesEntity(
      chant: chant,
      audioLocalPath: '/audio',
      lyricsLocalPath: '/lyrics',
      audioVersion: 2,
      lyricsVersion: 2,
    );
    final progress = CachingProgressEntity(progress: 1, results: [(chant: chant, localResources: resources)]);
    final repository = MockChantRepository();
    final cache = MockCacheChantsUseCase();
    final audio = MockChantingAudioService();
    final app = MockChantingAppPort();
    when(() => audio.stop()).thenAnswer((_) async {});
    when(() => repository.queryAll()).thenAnswer((_) async => [chant]);
    when(() => cache.execute(['chant'], [chant])).thenAnswer((_) => Stream.value(progress));
    when(() => audio.setup([resources])).thenAnswer((_) async => Duration.zero);
    when(() => audio.play()).thenAnswer((_) async {});
    when(() => app.getAuthSession()).thenAnswer((_) async => (userId: null, isAuthenticated: false));
    final useCase = StartChantingUseCase(
      chantRepo: repository,
      cacheChantsUseCase: cache,
      chantingAudioService: audio,
      chantingAppPort: app,
    );

    expect(await useCase.execute(['chant'], isCancelled: notCancelled).toList(), [progress]);
    verifyInOrder([
      () => audio.stop(),
      () => repository.queryAll(),
      () => cache.execute(['chant'], [chant]),
      () => audio.setup([resources]),
      () => audio.play(),
      () => app.getAuthSession(),
    ]);
  });

  test('does not play when audio setup fails', () async {
    final chant = chantFixture('chant');
    final resources = ChantLocalResourcesEntity(
      chant: chant,
      audioLocalPath: '/audio',
      lyricsLocalPath: '/lyrics',
      audioVersion: 2,
      lyricsVersion: 2,
    );
    final repository = MockChantRepository();
    final cache = MockCacheChantsUseCase();
    final audio = MockChantingAudioService();
    final app = MockChantingAppPort();
    when(() => audio.stop()).thenAnswer((_) async {});
    when(() => repository.queryAll()).thenAnswer((_) async => [chant]);
    when(() => cache.execute(['chant'], [chant])).thenAnswer(
      (_) => Stream.value(CachingProgressEntity(progress: 1, results: [(chant: chant, localResources: resources)])),
    );
    final error = StateError('setup failed');
    when(() => audio.setup([resources])).thenThrow(error);
    final useCase = StartChantingUseCase(
      chantRepo: repository,
      cacheChantsUseCase: cache,
      chantingAudioService: audio,
      chantingAppPort: app,
    );

    await expectLater(
      useCase.execute(['chant'], isCancelled: notCancelled),
      emitsInOrder([isA<CachingProgressEntity>(), emitsError(same(error))]),
    );
    verifyNever(() => audio.play());
    verifyNever(() => app.getAuthSession());
  });

  group('cancelled after caching', () {
    final chant = chantFixture('chant');
    final resources = ChantLocalResourcesEntity(
      chant: chant,
      audioLocalPath: '/audio',
      lyricsLocalPath: '/lyrics',
      audioVersion: 2,
      lyricsVersion: 2,
    );
    final progress = CachingProgressEntity(progress: 1, results: [(chant: chant, localResources: resources)]);
    late MockChantingAudioService audio;
    late MockChantingAppPort app;
    late StartChantingUseCase useCase;

    setUp(() {
      final repository = MockChantRepository();
      final cache = MockCacheChantsUseCase();
      audio = MockChantingAudioService();
      app = MockChantingAppPort();
      when(() => audio.stop()).thenAnswer((_) async {});
      when(() => repository.queryAll()).thenAnswer((_) async => [chant]);
      when(() => cache.execute(['chant'], [chant])).thenAnswer((_) => Stream.value(progress));
      when(() => audio.setup([resources])).thenAnswer((_) async => Duration.zero);
      when(() => audio.play()).thenAnswer((_) async {});
      when(() => app.getAuthSession()).thenAnswer((_) async => (userId: null, isAuthenticated: false));
      useCase = StartChantingUseCase(
        chantRepo: repository,
        cacheChantsUseCase: cache,
        chantingAudioService: audio,
        chantingAppPort: app,
      );
    });

    test('skips audio setup', () async {
      expect(await useCase.execute(['chant'], isCancelled: () => true).toList(), [progress]);
      verifyNever(() => audio.setup([resources]));
      verifyNever(() => audio.play());
      verifyNever(() => app.getAuthSession());
    });

    // Mirrors ChantingCubit.close() while the audio is being set up.
    test('does not play when the subscription is cancelled during setup', () async {
      final setup = Completer<Duration>();
      when(() => audio.setup([resources])).thenAnswer((_) => setup.future);
      var cancelled = false;
      final subscription = useCase.execute(['chant'], isCancelled: () => cancelled).listen(null);
      await untilCalled(() => audio.setup([resources]));

      cancelled = true;
      final cancelling = subscription.cancel();
      setup.complete(Duration.zero);
      await cancelling;

      verifyNever(() => audio.play());
      verifyNever(() => app.getAuthSession());
    });

    test('does not show presence when cancelled while play starts', () async {
      final play = Completer<void>();
      when(() => audio.play()).thenAnswer((_) => play.future);
      var cancelled = false;
      final done = useCase.execute(['chant'], isCancelled: () => cancelled).toList();
      await untilCalled(() => audio.play());

      cancelled = true;
      play.complete();
      await done;

      verifyNever(() => app.getAuthSession());
    });
  });

  group('offline', () {
    late MockChantRepository repository;
    late MockCacheChantsUseCase cache;
    late MockChantingAudioService audio;
    late MockChantingAppPort app;
    late StartChantingUseCase useCase;

    setUp(() {
      repository = MockChantRepository();
      cache = MockCacheChantsUseCase();
      audio = MockChantingAudioService();
      app = MockChantingAppPort();
      when(() => audio.stop()).thenAnswer((_) async {});
      when(() => repository.queryAll()).thenThrow(Exception('offline'));
      useCase = StartChantingUseCase(
        chantRepo: repository,
        cacheChantsUseCase: cache,
        chantingAudioService: audio,
        chantingAppPort: app,
      );
    });

    test('falls back to cached chant list and plays cached chants', () async {
      final chant = chantFixture('chant');
      final resources = ChantLocalResourcesEntity(
        chant: chant,
        audioLocalPath: '/audio',
        lyricsLocalPath: '/lyrics',
        audioVersion: 2,
        lyricsVersion: 2,
      );
      final progress = CachingProgressEntity(progress: 1, results: [(chant: chant, localResources: resources)]);
      when(() => repository.queryAll(preferCache: true)).thenAnswer((_) async => [chant]);
      when(() => cache.execute(['chant'], [chant])).thenAnswer((_) => Stream.value(progress));
      when(() => audio.setup([resources])).thenAnswer((_) async => Duration.zero);
      when(() => audio.play()).thenAnswer((_) async {});
      when(() => app.getAuthSession()).thenAnswer((_) async => (userId: null, isAuthenticated: false));

      expect(await useCase.execute(['chant'], isCancelled: notCancelled).toList(), [progress]);
      verify(() => audio.play()).called(1);
    });

    test('throws offline exception when cached chant list is empty', () async {
      when(() => repository.queryAll(preferCache: true)).thenAnswer((_) async => []);

      await expectLater(
        useCase.execute(['chant'], isCancelled: notCancelled),
        emitsError(isA<ChantsUnavailableOfflineException>()),
      );
      verifyNever(() => audio.play());
    });

    test('throws offline exception when a download is needed', () async {
      final chant = chantFixture('chant');
      when(() => repository.queryAll(preferCache: true)).thenAnswer((_) async => [chant]);
      when(() => cache.execute(['chant'], [chant])).thenAnswer((_) => Stream.error(Exception('network')));

      await expectLater(
        useCase.execute(['chant'], isCancelled: notCancelled),
        emitsError(isA<ChantsUnavailableOfflineException>()),
      );
      verifyNever(() => audio.play());
    });
  });
}
