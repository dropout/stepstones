import 'package:core/core.dart';
import 'package:chanting/src/domain/entity/chant_cache_entity.dart';
import 'package:chant_schema/chant_schema.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cache_validation_result_entity.freezed.dart';
part 'cache_validation_result_entity.g.dart';

@freezed
sealed class CacheValidationResultEntity
    with _$CacheValidationResultEntity
    implements SerializableEntity {
  const CacheValidationResultEntity._();

  const factory CacheValidationResultEntity({
    required ChantEntity chant,
    required bool isAudioCacheValid,
    required bool isLyricsCacheValid,
    @Default(false) bool isCoverCacheValid,
    String? audioCachePath,
    String? lyricsCachePath,
    String? coverCachePath,
    ChantCacheEntity? audioCacheEntry,
    ChantCacheEntity? lyricsCacheEntry,
    ChantCacheEntity? coverCacheEntry,
  }) = _CacheValidationResultEntity;

  factory CacheValidationResultEntity.fromJson(Map<String, Object?> json) =>
      _$CacheValidationResultEntityFromJson(json);

  @override
  String get id => chant.id;

  /// Audio and lyrics are required to play; the cover is best-effort.
  bool get isValid => isAudioCacheValid && isLyricsCacheValid;

  bool get hasInvalidAssets => !isValid || !isCoverCacheValid;

  bool getAssetValidity(ChantAssetType type) => switch (type) {
    .audio => isAudioCacheValid,
    .lyrics => isLyricsCacheValid,
    .cover => isCoverCacheValid,
  };

  ChantCacheEntity? getCacheEntryForType(ChantAssetType type) =>
      switch (type) {
        .audio => audioCacheEntry,
        .lyrics => lyricsCacheEntry,
        .cover => coverCacheEntry,
      };

  String? getCachePathForType(ChantAssetType type) => switch (type) {
    .audio => audioCachePath,
    .lyrics => lyricsCachePath,
    .cover => coverCachePath,
  };
}
