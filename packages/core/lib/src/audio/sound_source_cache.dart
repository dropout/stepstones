import 'package:core/src/domain/enum/sound.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Loads each [Sound] asset into the SoLoud engine once and shares it.
///
/// SoLoud keys loaded sounds by file, so two owners loading the same asset end
/// up sharing one native sound, and either disposing it breaks the other.
/// Every player of [Sound]s goes through this cache and never disposes what it
/// gets; sources live until [dispose].
class SoundSourceCache {
  final SoLoud _soloud;
  final Map<Sound, Future<AudioSource>> _sources = {};

  SoundSourceCache(this._soloud);

  /// The cache shared by every player of [SoLoud.instance].
  static final SoundSourceCache instance = SoundSourceCache(SoLoud.instance);

  /// The loaded source for [sound]; concurrent calls share one load.
  ///
  /// [mode] only applies to the first load of [sound].
  Future<AudioSource> get(Sound sound, {LoadMode mode = LoadMode.memory}) {
    final cached = _sources[sound];
    if (cached != null) return cached;

    final loading = _soloud.loadAsset(sound.assetPath, mode: mode);
    _sources[sound] = loading;
    // A failed load is forgotten so the next call can retry.
    loading.then<void>(
      (_) {},
      onError: (Object _) {
        if (identical(_sources[sound], loading)) _sources.remove(sound);
      },
    );
    return loading;
  }

  /// Frees every loaded source; later [get] calls load them again.
  Future<void> dispose() async {
    final pending = _sources.values.toList();
    _sources.clear();
    for (final loading in pending) {
      try {
        final source = await loading;
        if (_soloud.isInitialized) await _soloud.disposeSource(source);
      } catch (_) {
        // A failed load has nothing to free.
      }
    }
  }
}
