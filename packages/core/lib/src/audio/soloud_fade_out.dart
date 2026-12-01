import 'package:flutter_soloud/flutter_soloud.dart';

/// Default fade-out used when a discrete sound is stopped early.
const defaultSoundFadeOut = Duration(milliseconds: 512);

extension SoLoudFadeOut on SoLoud {
  /// Fades [handle] to silence over [fade], then stops it.
  /// Does nothing when the engine is down or the sound has already ended.
  void fadeOutAndStop(SoundHandle handle, {Duration fade = defaultSoundFadeOut}) {
    if (!isInitialized || !getIsValidVoiceHandle(handle)) return;
    fadeVolume(handle, 0, fade);
    scheduleStop(handle, fade);
  }
}
