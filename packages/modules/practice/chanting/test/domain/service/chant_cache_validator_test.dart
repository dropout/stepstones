import 'package:chant_schema/chant_schema.dart';
import 'package:chanting/src/domain/service/chant_cache_validator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../chanting_mock_definitions.dart';
import '../../support/cache_fixtures.dart';

void main() {
  test('preserves both existing entries when assets require replacement', () async {
    final repository = MockChantCacheRepository();
    final files = MockChantCacheFileAccess();
    final audio = cacheEntryFixture('chant', ChantAssetType.audio, '/old/audio');
    final lyrics = cacheEntryFixture('chant', ChantAssetType.lyrics, '/old/lyrics');
    when(() => repository.readEntry('chant', ChantAssetType.audio)).thenAnswer((_) async => audio);
    when(() => repository.readEntry('chant', ChantAssetType.lyrics)).thenAnswer((_) async => lyrics);
    when(() => repository.readEntry('chant', ChantAssetType.cover)).thenAnswer((_) async => null);

    final result = await ChantCacheValidator(
      chantCacheRepo: repository,
      fileAccess: files,
    ).validate(chantFixture('chant'));

    expect(result.isValid, isFalse);
    expect(result.audioCacheEntry, audio);
    expect(result.lyricsCacheEntry, lyrics);
  });

  test('preserves valid and missing entries independently', () async {
    final repository = MockChantCacheRepository();
    final files = MockChantCacheFileAccess();
    final audio = cacheEntryFixture('chant', ChantAssetType.audio, '/audio', version: 2);
    when(() => repository.readEntry('chant', ChantAssetType.audio)).thenAnswer((_) async => audio);
    when(() => repository.readEntry('chant', ChantAssetType.lyrics)).thenAnswer((_) async => null);
    when(() => repository.readEntry('chant', ChantAssetType.cover)).thenAnswer((_) async => null);
    when(() => files.exists('/audio')).thenAnswer((_) async => true);
    when(() => files.sha256('/audio')).thenAnswer((_) async => chantFixture('chant').metaData.audioSha256);
    when(() => files.size('/audio')).thenAnswer((_) async => 3);
    registerFallbackValue(audio);
    when(() => repository.upsertEntry(any())).thenAnswer((_) async {});

    final result = await ChantCacheValidator(
      chantCacheRepo: repository,
      fileAccess: files,
    ).validate(chantFixture('chant'));

    expect(result.isAudioCacheValid, isTrue);
    expect(result.isLyricsCacheValid, isFalse);
    expect(result.audioCacheEntry, audio);
    expect(result.lyricsCacheEntry, isNull);
    expect(result.audioCachePath, '/audio');
  });

  group('cover', () {
    late MockChantCacheRepository repository;
    late MockChantCacheFileAccess files;

    setUp(() {
      repository = MockChantCacheRepository();
      files = MockChantCacheFileAccess();
      final audio = cacheEntryFixture('chant', ChantAssetType.audio, '/audio', version: 2);
      final lyrics = cacheEntryFixture('chant', ChantAssetType.lyrics, '/lyrics', version: 2);
      registerFallbackValue(audio);
      when(() => repository.readEntry('chant', ChantAssetType.audio)).thenAnswer((_) async => audio);
      when(() => repository.readEntry('chant', ChantAssetType.lyrics)).thenAnswer((_) async => lyrics);
      when(() => repository.upsertEntry(any())).thenAnswer((_) async {});
      when(() => files.exists(any())).thenAnswer((_) async => true);
      when(() => files.sha256('/audio')).thenAnswer((_) async => chantFixture('chant').metaData.audioSha256);
      when(() => files.sha256('/lyrics')).thenAnswer((_) async => chantFixture('chant').metaData.lyricsSha256);
      when(() => files.size('/audio')).thenAnswer((_) async => chantFixture('chant').metaData.audioBytes);
      when(() => files.size('/lyrics')).thenAnswer((_) async => chantFixture('chant').metaData.lyricsBytes);
    });

    ChantCacheValidator validator() => ChantCacheValidator(chantCacheRepo: repository, fileAccess: files);

    test('reports a valid cover with its path', () async {
      final cover = cacheEntryFixture('chant', ChantAssetType.cover, '/cover');
      when(() => repository.readEntry('chant', ChantAssetType.cover)).thenAnswer((_) async => cover);
      when(() => files.size('/cover')).thenAnswer((_) async => chantFixture('chant').metaData.coverBytes);

      final result = await validator().validate(chantFixture('chant'));

      expect(result.isCoverCacheValid, isTrue);
      expect(result.coverCachePath, '/cover');
      expect(result.coverCacheEntry, cover);
      expect(result.hasInvalidAssets, isFalse);
    });

    test('a missing cover keeps required assets valid', () async {
      when(() => repository.readEntry('chant', ChantAssetType.cover)).thenAnswer((_) async => null);

      final result = await validator().validate(chantFixture('chant'));

      expect(result.isValid, isTrue);
      expect(result.isCoverCacheValid, isFalse);
      expect(result.coverCachePath, isNull);
      expect(result.hasInvalidAssets, isTrue);
    });

    test('a failing cover check does not fail validation', () async {
      when(() => repository.readEntry('chant', ChantAssetType.cover)).thenThrow(Exception('db'));

      final result = await validator().validate(chantFixture('chant'));

      expect(result.isValid, isTrue);
      expect(result.isCoverCacheValid, isFalse);
      expect(result.coverCacheEntry, isNull);
    });
  });
}
