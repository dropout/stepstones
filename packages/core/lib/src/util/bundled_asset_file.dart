import 'dart:io';

import 'package:core/src/util/logger_mixin.dart';
import 'package:flutter/services.dart';

/// Copies a bundled asset to a temporary file for APIs that only accept a file URI,
/// such as lock-screen artwork.
///
/// The file is written once and reused; it is written again if the OS clears it.
class BundledAssetFile with LoggerMixin {
  final String assetKey;
  final String fileName;
  final Future<Directory> Function() temporaryDirectoryProvider;
  final AssetBundle _assetBundle;
  Future<Uri?>? _uri;

  BundledAssetFile({
    required this.assetKey,
    required this.fileName,
    required this.temporaryDirectoryProvider,
    AssetBundle? assetBundle,
  }) : _assetBundle = assetBundle ?? rootBundle;

  /// The file's URI, or null when the asset cannot be written; a failure is retried on the next call.
  Future<Uri?> uri() async {
    final cached = _uri;
    if (cached != null) {
      final uri = await cached;
      if (uri != null && await File.fromUri(uri).exists()) return uri;
    }

    final materialization = _materialize();
    _uri = materialization;
    final uri = await materialization;
    // Only clear our own failed attempt, not a newer one started meanwhile.
    if (uri == null && identical(_uri, materialization)) {
      _uri = null;
    }
    return uri;
  }

  Future<Uri?> _materialize() async {
    try {
      final bytes = await _assetBundle.load(assetKey);
      final directory = await temporaryDirectoryProvider();
      final file = File('${directory.path}/$fileName');
      await file.writeAsBytes(bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes), flush: true);
      return file.uri;
    } catch (e, stack) {
      logger.w('Bundled asset $assetKey unavailable as a file', error: e, stackTrace: stack);
      return null;
    }
  }
}
