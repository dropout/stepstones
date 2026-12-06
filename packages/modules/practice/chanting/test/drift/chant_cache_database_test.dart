import 'package:chanting/src/drift/chant_cache_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

const _v1Schema = '''
CREATE TABLE "chant_cache_entries" ("id" TEXT NOT NULL, "content_id" TEXT NOT NULL, "asset_type" TEXT NOT NULL,
"storage_path" TEXT NOT NULL, "local_file_path" TEXT NOT NULL, "cached_version" INTEGER NOT NULL,
"remote_updated_at_epoch_ms" INTEGER NOT NULL, "remote_hash" TEXT NULL, "remote_bytes" INTEGER NULL,
"is_valid" INTEGER NOT NULL DEFAULT 0 CHECK ("is_valid" IN (0, 1)), "download_state" TEXT NOT NULL DEFAULT 'pending',
"failure_count" INTEGER NOT NULL DEFAULT 0, "last_error" TEXT NULL, "last_validated_at_epoch_ms" INTEGER NULL,
"created_at_epoch_ms" INTEGER NOT NULL, "updated_at_epoch_ms" INTEGER NOT NULL, PRIMARY KEY ("id"),
UNIQUE ("content_id", "asset_type"), CHECK(asset_type IN ('audio', 'lyrics')));
''';

ChantCacheEntriesCompanion _entry(String contentId, String assetType) => ChantCacheEntriesCompanion.insert(
  id: '$contentId:$assetType',
  contentId: contentId,
  assetType: assetType,
  storagePath: '/chants/$contentId/$assetType',
  localFilePath: '/local/$contentId/$assetType',
  cachedVersion: 1,
  remoteUpdatedAtEpochMs: 1,
  createdAtEpochMs: 1,
  updatedAtEpochMs: 1,
);

void main() {
  test('a new database accepts cover entries', () async {
    final db = ChantCacheDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);

    await db.into(db.chantCacheEntries).insert(_entry('chant', 'cover'));

    expect(await db.select(db.chantCacheEntries).get(), hasLength(1));
  });

  test('upgrading from v1 keeps entries and accepts cover entries', () async {
    final raw = sqlite3.openInMemory()
      ..execute(_v1Schema)
      ..execute(
        "INSERT INTO chant_cache_entries (id, content_id, asset_type, storage_path, local_file_path, cached_version, "
        "remote_updated_at_epoch_ms, is_valid, created_at_epoch_ms, updated_at_epoch_ms) "
        "VALUES ('chant:audio', 'chant', 'audio', '/s', '/l', 1, 1, 1, 1, 1)",
      )
      ..userVersion = 1;
    final db = ChantCacheDatabase.forTesting(NativeDatabase.opened(raw));
    addTearDown(db.close);

    await db.into(db.chantCacheEntries).insert(_entry('chant', 'cover'));

    final rows = await db.select(db.chantCacheEntries).get();
    expect(rows.map((r) => r.assetType), unorderedEquals(['audio', 'cover']));
    expect(rows.firstWhere((r) => r.assetType == 'audio').isValid, isTrue);
  });

  test('unknown asset types are still rejected', () async {
    final db = ChantCacheDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);

    await expectLater(db.into(db.chantCacheEntries).insert(_entry('chant', 'video')), throwsA(isA<SqliteException>()));
  });
}
