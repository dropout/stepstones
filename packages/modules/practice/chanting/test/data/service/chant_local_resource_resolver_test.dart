import 'dart:io';

import 'package:chanting/src/data/service/chant_cache_file_system.dart';
import 'package:chanting/src/data/service/chant_local_resource_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/cache_fixtures.dart';

void main() {
  late Directory directory;
  late ChantLocalResourceResolver resolver;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('chant-resolver-test');
    resolver = ChantLocalResourceResolver(
      chantCacheFileSystem: ChantCacheFileSystem(documentsDirectoryProvider: () async => directory),
    );
  });

  tearDown(() => directory.delete(recursive: true));

  test('exposes the cover path when the cover is cached', () async {
    final chant = chantFixture('chant');
    final coverPath = '${directory.path}/chant_cache/chant/chant_${chant.metaData.coverVersion}.jpg';
    await File(coverPath).create(recursive: true);

    final resources = await resolver.resolve(chant);

    expect(resources.coverLocalPath, coverPath);
  });

  test('leaves the cover path empty when the cover is not cached', () async {
    final resources = await resolver.resolve(chantFixture('chant'));

    expect(resources.coverLocalPath, isNull);
    expect(resources.audioLocalPath, endsWith('chant_2.mp3'));
  });
}
