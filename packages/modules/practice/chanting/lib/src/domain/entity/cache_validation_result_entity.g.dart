// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cache_validation_result_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CacheValidationResultEntity _$CacheValidationResultEntityFromJson(
  Map<String, dynamic> json,
) => _CacheValidationResultEntity(
  chant: ChantEntity.fromJson(json['chant'] as Map<String, dynamic>),
  isAudioCacheValid: json['isAudioCacheValid'] as bool,
  isLyricsCacheValid: json['isLyricsCacheValid'] as bool,
  isCoverCacheValid: json['isCoverCacheValid'] as bool? ?? false,
  audioCachePath: json['audioCachePath'] as String?,
  lyricsCachePath: json['lyricsCachePath'] as String?,
  coverCachePath: json['coverCachePath'] as String?,
  audioCacheEntry: json['audioCacheEntry'] == null
      ? null
      : ChantCacheEntity.fromJson(
          json['audioCacheEntry'] as Map<String, dynamic>,
        ),
  lyricsCacheEntry: json['lyricsCacheEntry'] == null
      ? null
      : ChantCacheEntity.fromJson(
          json['lyricsCacheEntry'] as Map<String, dynamic>,
        ),
  coverCacheEntry: json['coverCacheEntry'] == null
      ? null
      : ChantCacheEntity.fromJson(
          json['coverCacheEntry'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$CacheValidationResultEntityToJson(
  _CacheValidationResultEntity instance,
) => <String, dynamic>{
  'chant': instance.chant,
  'isAudioCacheValid': instance.isAudioCacheValid,
  'isLyricsCacheValid': instance.isLyricsCacheValid,
  'isCoverCacheValid': instance.isCoverCacheValid,
  'audioCachePath': instance.audioCachePath,
  'lyricsCachePath': instance.lyricsCachePath,
  'coverCachePath': instance.coverCachePath,
  'audioCacheEntry': instance.audioCacheEntry,
  'lyricsCacheEntry': instance.lyricsCacheEntry,
  'coverCacheEntry': instance.coverCacheEntry,
};
