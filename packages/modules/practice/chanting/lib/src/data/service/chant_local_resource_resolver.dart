import 'package:chanting/src/data/service/chant_cache_file_system.dart';
import 'package:chant_schema/chant_schema.dart';
import 'package:chanting/src/domain/entity/chant_local_resources_entity.dart';
import 'package:chanting/src/domain/service/chant_cache_services.dart';

/// Maps chants to their expected local cache file paths; the cover only when it is cached.
class ChantLocalResourceResolver implements ChantLocalResourcesService {
  final ChantCacheFileSystem chantCacheFileSystem;

  ChantLocalResourceResolver({required this.chantCacheFileSystem});

  @override
  Future<ChantLocalResourcesEntity> resolve(ChantEntity chant) async =>
      (await collectLocalResource(chant)).localResources;

  Future<({String chantId, ChantLocalResourcesEntity localResources})> collectLocalResource(ChantEntity chant) async {
    final metadata = chant.metaData;
    final audioPath = await chantCacheFileSystem.buildCacheFilePath(
      contentId: chant.id,
      assetType: .audio,
      version: metadata.audioVersion,
    );
    final lyricsPath = await chantCacheFileSystem.buildCacheFilePath(
      contentId: chant.id,
      assetType: .lyrics,
      version: metadata.lyricsVersion,
    );
    final coverPath = await chantCacheFileSystem.buildCacheFilePath(
      contentId: chant.id,
      assetType: .cover,
      version: metadata.coverVersion,
    );
    // Failed cover downloads are deleted, so an existing file is a validated one.
    final coverExists = await chantCacheFileSystem.exists(coverPath);
    return (
      chantId: chant.id,
      localResources: ChantLocalResourcesEntity(
        chant: chant,
        audioLocalPath: audioPath,
        lyricsLocalPath: lyricsPath,
        audioVersion: metadata.audioVersion,
        lyricsVersion: metadata.lyricsVersion,
        coverLocalPath: coverExists ? coverPath : null,
      ),
    );
  }

  Future<List<({String chantId, ChantLocalResourcesEntity localResources})>> collectLocalResources(
    List<ChantEntity> chants,
  ) async {
    final localResources = <({String chantId, ChantLocalResourcesEntity localResources})>[];
    for (final chant in chants) {
      localResources.add(await collectLocalResource(chant));
    }
    return localResources;
  }
}
