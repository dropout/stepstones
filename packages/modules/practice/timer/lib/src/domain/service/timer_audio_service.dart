import 'package:core/core.dart';
import 'package:timer/src/domain/entity/playback_state_entity.dart';
import 'package:timer/src/domain/entity/timer_settings_entity.dart';


/// An interface for a service that manages audio playback for a timer application.
abstract interface class TimerAudioService {

  Future<void> playSound(Sound sound);

  /// Fades out the cue that is playing and cancels one still loading.
  /// Unlike [stop], it leaves the background session alone.
  Future<void> stopSound();
  Future<void> start(TimerSettingsEntity timerSettings);
  Future<void> pause();
  Future<void> resume();
  Future<void> stop();

  bool get isPlaying;
  Stream<bool> get isPlayingStream;

  Stream<PlaybackStateEntity> get playbackStateStream;

}