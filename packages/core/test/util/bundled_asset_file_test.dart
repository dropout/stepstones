import 'dart:io';

import 'package:core/core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAssetBundle extends CachingAssetBundle {
  final List<int>? bytes;
  var loads = 0;

  _FakeAssetBundle([this.bytes]);

  @override
  Future<ByteData> load(String key) async {
    loads++;
    final data = bytes;
    if (data == null) throw StateError('Unable to load asset: $key');
    return ByteData.sublistView(Uint8List.fromList(data));
  }
}

void main() {
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('bundled-asset-file-test');
    addTearDown(() => directory.delete(recursive: true));
  });

  BundledAssetFile assetFile(AssetBundle bundle) => BundledAssetFile(
    assetKey: 'artwork.jpg',
    fileName: 'artwork.jpg',
    temporaryDirectoryProvider: () async => directory,
    assetBundle: bundle,
  );

  test('writes the asset once and reuses the file', () async {
    final bundle = _FakeAssetBundle([1, 2, 3]);
    final file = assetFile(bundle);

    final first = await file.uri();
    final second = await file.uri();

    expect(first, Uri.file('${directory.path}/artwork.jpg'));
    expect(second, first);
    expect(await File.fromUri(first!).readAsBytes(), [1, 2, 3]);
    expect(bundle.loads, 1);
  });

  test('writes the file again after it was deleted', () async {
    final bundle = _FakeAssetBundle([1]);
    final file = assetFile(bundle);
    final uri = await file.uri();
    await File.fromUri(uri!).delete();

    expect(await file.uri(), uri);
    expect(await File.fromUri(uri).exists(), isTrue);
    expect(bundle.loads, 2);
  });

  test('returns null when the asset cannot be loaded and retries next time', () async {
    final bundle = _FakeAssetBundle();
    final file = assetFile(bundle);

    expect(await file.uri(), isNull);
    expect(await file.uri(), isNull);
    expect(bundle.loads, 2);
  });
}
