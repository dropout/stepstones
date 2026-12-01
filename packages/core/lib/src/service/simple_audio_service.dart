import 'dart:async';

import 'package:core/src/audio/soloud_fade_out.dart';
import 'package:core/src/audio/sound_source_cache.dart';
import 'package:core/src/domain/enum/sound.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// A simple audio service that can play discrete sounds without
/// maintaining an active media session with the OS.
class SimpleAudioService {
  final SoLoud _soloud;

  /// Shared with other players, so sources are never disposed here.
  final SoundSourceCache _sources;

  /// How long a sound takes to fade out when stopped or replaced.
  final Duration fadeOut;

  SoundHandle? _soundHandle;

  /// Bumped on every play/stop so a play that is still loading its asset
  /// can tell it has been superseded.
  int _generation = 0;

  final StreamController<bool> _isPlayingController = StreamController<bool>.broadcast();

  SimpleAudioService({
    required this._soloud,
    required this._sources,
    this.fadeOut = defaultSoundFadeOut,
  });

  bool get isPlaying {
    final handle = _soundHandle;
    if (handle != null && _soloud.getIsValidVoiceHandle(handle)) {
      return _soloud.getPause(handle) == false;
    } else {
      return false;
    }
  }

  Stream<bool> get isPlayingStream => _isPlayingController.stream;

  Future<void> play(Sound sound) async {
    final generation = ++_generation;
    _fadeOutCurrent();

    final source = await _sources.get(sound);
    if (generation != _generation || _isPlayingController.isClosed) return;

    final handle = _soloud.play(source);
    _soundHandle = handle;
    _isPlayingController.add(true);
    // Per-handle events: other players may be using the same shared source.
    unawaited(
      source.soundEvents
          .firstWhere((e) => e.handle == handle)
          .then<void>((_) => _onFinished(handle), onError: (Object _) => _onFinished(handle)),
    );
  }

  void _onFinished(SoundHandle handle) {
    // A faded-out sound finishing must not flip the state of a newer one.
    if (_soundHandle != handle || _isPlayingController.isClosed) return;
    _soundHandle = null;
    _isPlayingController.add(false);
  }

  Future<void> stop() async {
    _generation++;
    final wasPlaying = _soundHandle != null;
    _fadeOutCurrent();
    if (wasPlaying && !_isPlayingController.isClosed) {
      _isPlayingController.add(false);
    }
  }

  void _fadeOutCurrent() {
    final handle = _soundHandle;
    _soundHandle = null;
    if (handle != null) _soloud.fadeOutAndStop(handle, fade: fadeOut);
  }

  Future<void> dispose() async {
    _generation++;
    _fadeOutCurrent();
    await _isPlayingController.close();
  }
}
