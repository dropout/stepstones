import 'dart:convert';

import 'package:chanting/src/data/mapper/chant_local_resources_mapper.dart';
import 'package:chanting/src/domain/entity/chant_local_resources_entity.dart';
import 'package:chanting/src/public/model/chant_local_resources.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/cache_fixtures.dart';

void main() {
  test('carries the cover path through the public model and its encoded JSON', () {
    final entity = ChantLocalResourcesEntity(
      chant: chantFixture('chant'),
      audioLocalPath: '/audio',
      lyricsLocalPath: '/lyrics',
      audioVersion: 2,
      lyricsVersion: 2,
      coverLocalPath: '/cover',
    );

    final decoded = ChantLocalResources.fromJson(
      jsonDecode(jsonEncode(entity.toApi())) as Map<String, Object?>,
    );

    expect(decoded.coverLocalPath, '/cover');
    expect(decoded.toDomain().coverLocalPath, '/cover');
  });
}
