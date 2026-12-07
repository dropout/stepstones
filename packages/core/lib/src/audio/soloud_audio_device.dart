import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

extension SoLoudAudioDevice on SoLoud {
  /// Starts the output device if it is not running, before resuming playback.
  ///
  /// After an OS interruption (e.g. a phone call) iOS does not always send the
  /// matching end event, which leaves SoLoud silently refusing to restart the
  /// device on play or unpause. An explicit start clears that state and
  /// reactivates the audio session.
  /// Never throws: a device that still cannot start is only logged.
  Future<void> ensureAudioDeviceStarted() async {
    if (!isInitialized || getAudioDeviceState() == AudioDeviceState.started) return;
    try {
      await startAudioDevice();
    } on SoLoudException catch (e) {
      debugPrint('Audio device could not be started: $e');
    }
  }
}
