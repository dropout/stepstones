import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

import 'package:chanting/chanting.dart';
import 'package:timer/timer.dart';

/// The main audio handler for the app that manages switching
/// between different audio handlers
class DefaultAppAudioHandler extends SwitchAudioHandler implements AppAudioHandler {
  /// The action name for switching audio handlers.
  static const switchAction = 'switchToHandler';

  /// Share of the volume kept while another app's sound ducks ours.
  static const duckedVolumeFactor = 0.3;

  /// The [SoLoudChantingAudioHandler] that handles chanting-related audio
  /// actions using fluttersoloud.
  final SoLoudChantingAudioHandler _soLoudChantingAudioHandler;

  /// The [SoTimerAudioHandler] that handles timer-related audio actions.
  final SoTimerAudioHandler _timerAudioHandler;

  /// Stream controller for audio route change events.
  final StreamController<void> _routeChangeController = StreamController<void>.broadcast();

  /// List of subscriptions to audio session events.
  final List<StreamSubscription> _routeChangeSubs = [];

  /// Engine whose global volume is lowered while ducked.
  final SoLoud soloud;

  /// Whether an interruption paused playback that should resume once it ends.
  bool _pausedByInterruption = false;

  /// The global volume before ducking, or null when not ducked.
  double? _volumeBeforeDuck;

  /// Creates an [DefaultAppAudioHandler] that initializes with the [SoTimerAudioHandler]
  /// as the default handler.
  DefaultAppAudioHandler(
    this._timerAudioHandler,
    this._soLoudChantingAudioHandler, {
    required this.soloud,
    Future<AudioSession>? session,
  }) : super(_timerAudioHandler) {
    _listenToSession(session ?? AudioSession.instance);
  }

  Future<void> _listenToSession(Future<AudioSession> sessionFuture) async {
    final session = await sessionFuture;
    void onRouteChange(_) => _routeChangeController.add(null);

    _routeChangeSubs
      ..add(session.devicesChangedEventStream.listen(onRouteChange))
      ..add(session.becomingNoisyEventStream.listen(onRouteChange))
      ..add(session.interruptionEventStream.listen(_onInterruption));
  }

  /// Pauses for calls and similar interruptions and ducks under short sounds
  /// such as Android notifications.
  void _onInterruption(AudioInterruptionEvent event) {
    if (event.type == AudioInterruptionType.duck) {
      event.begin ? _duck() : _unduck();
      return;
    }
    if (event.begin) {
      if (!(playbackState.valueOrNull?.playing ?? false)) return;
      _pausedByInterruption = true;
      unawaited(super.pause());
    } else {
      // iOS reports `pause` on end only when the system allows playback to resume.
      final resume = _pausedByInterruption && event.type == AudioInterruptionType.pause;
      _pausedByInterruption = false;
      if (resume) unawaited(super.play());
    }
  }

  void _duck() {
    if (!soloud.isInitialized) return;
    _volumeBeforeDuck ??= soloud.getGlobalVolume();
    soloud.setGlobalVolume(_volumeBeforeDuck! * duckedVolumeFactor);
  }

  void _unduck() {
    final volume = _volumeBeforeDuck;
    if (volume == null) return;
    _volumeBeforeDuck = null;
    if (soloud.isInitialized) soloud.setGlobalVolume(volume);
  }

  @override
  Future<void> play() {
    _pausedByInterruption = false;
    return super.play();
  }

  @override
  Future<void> stop() {
    _pausedByInterruption = false;
    _unduck();
    return super.stop();
  }

  @override
  Future<Duration> get outputLatency async {
    if (Platform.isIOS) {
      return AVAudioSession().outputLatency;
    } else {
      return Duration.zero;
    }
  }

  // Stream<void> get devicesChangedStream async => (await AudioSession.instance).devicesChangedEventStream;

  @override
  Stream<void> get audioRouteChangeStream => _routeChangeController.stream;

  /// Overrides the [customAction] method to handle switching between audio
  /// handlers based on the received custom action. When a `switchToHandler`
  /// action is received, it checks the `handlerId` in the extras to determine
  /// which handler to switch to and updates the `inner` handler accordingly.
  /// Any other custom actions are passed to the superclass implementation.
  @override
  Future<dynamic> customAction(
    String name, [
    Map<String, dynamic>? extras,
  ]) async {
    switch (name) {
      case switchAction:
        stop(); // stop everything that is ongoing
        String handlerId = extras!['handlerId'] as String;

        if (handlerId == SoLoudChantingAudioHandler.handlerId) {
          inner = _soLoudChantingAudioHandler;
        }

        if (handlerId == SoTimerAudioHandler.handlerId) {
          inner = _timerAudioHandler;
        }

        debugPrint('Switched to $handlerId');
        return null;
      default:
        return super.customAction(name, extras);
    }
  }

  @override
  void switchToTimerAudioHandler() {
    customAction(switchAction, {'handlerId': SoTimerAudioHandler.handlerId});
  }

  @override
  void switchToChantingAudioHandler() {
    customAction(switchAction, {
      'handlerId': SoLoudChantingAudioHandler.handlerId,
    });
  }

  /// Closes all audio handlers when the app audio handler is closed.
  void close() {
    _routeChangeController.close();
    for (final sub in _routeChangeSubs) {
      sub.cancel();
    }
    _soLoudChantingAudioHandler.close();
    _timerAudioHandler.close();
    unawaited(SoundSourceCache.instance.dispose());
  }
}
