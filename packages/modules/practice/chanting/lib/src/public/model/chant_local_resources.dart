import 'package:core/core.dart';
import 'package:chanting/src/public/model/chant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chant_local_resources.freezed.dart';
part 'chant_local_resources.g.dart';

@freezed
sealed class ChantLocalResources
    with _$ChantLocalResources
    implements SerializableEntity {
  const ChantLocalResources._();

  const factory ChantLocalResources({
    required Chant chant,
    required String audioLocalPath,
    required String lyricsLocalPath,
    required int audioVersion,
    required int lyricsVersion,
    // Null when the cover is not cached; playback falls back to default artwork.
    String? coverLocalPath,
    @Default(false) bool usedStaleCache,
  }) = _ChantLocalResources;

  factory ChantLocalResources.fromJson(Map<String, Object?> json) =>
      _$ChantLocalResourcesFromJson(json);

  @override
  String get id => chant.id;
}
