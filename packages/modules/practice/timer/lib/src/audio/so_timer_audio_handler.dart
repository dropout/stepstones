import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:assets/assets.dart';
import 'package:audio_service/audio_service.dart';
import 'package:core/core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timer/l10n/timer_localizations.dart';
import 'package:timer/src/public/model/timer_settings.dart';

enum SoTimerHandlerCustomAction { start, playSound, stopSound }

/// Custom [AudioHandler] that manages audio for the timer session, including
/// maintaining an active media session for background execution and lock screen
/// integration, as well as playing discrete sounds for timer cues.
/// It also serves as a source of truth for the timer.
///
/// Uses [flutter_soloud] for audio playback instead of just_audio.
class SoTimerAudioHandler extends BaseAudioHandler with LoggerMixin {
  static const handlerId = 'TimerAudioHandler';

  final SoLoud soloud;
  final AssetBundle _assetBundle;
  final Future<Directory> Function() temporaryDirectoryProvider;
  Future<Uri?>? _artworkUri;

  /// Cached [AudioSource] for the silent background audio used to hold
  /// the OS media session open. Kept across sessions to avoid reloading.
  AudioSource? _bgSource;

  /// Active [SoundHandle] for the looping background audio.
  SoundHandle? _bgHandle;

  /// Cache of preloaded [AudioSource]s for bell sounds, keyed by [Sound].
  final Map<Sound, AudioSource> _soundSources = {};

  /// Active [SoundHandle] for the most recently played discrete sound.
  SoundHandle? _soundHandle;

  /// Bumped by [stop]; a [_start] still awaiting setup bails out when it changes.
  int _sessionGeneration = 0;

  /// Bumped by [_stopSound]; a [_playSound] still loading bails out when it changes.
  /// Kept apart from [_sessionGeneration] so [_start]'s own reset never drops a cue.
  int _soundGeneration = 0;

  Timer? _positionTimer;
  DateTime? _lastPositionUpdateTime;
  Duration _sessionDuration = Duration.zero;

  SoTimerAudioHandler({
    required this.soloud,
    AssetBundle? assetBundle,
    this.temporaryDirectoryProvider = getTemporaryDirectory,
  }) : _assetBundle = assetBundle ?? rootBundle,
       assert(
         soloud.isInitialized,
         'SoLoud instance must be initialized before creating the handler',
       );

  @override
  Future<dynamic> customAction(
    String name, [
    Map<String, dynamic>? extras,
  ]) async {
    final action = SoTimerHandlerCustomAction.values.firstWhere(
      (e) => e.name == name,
      orElse: () => throw UnimplementedError('Unknown custom action: $name'),
    );
    switch (action) {
      case SoTimerHandlerCustomAction.start:
        try {
          final timerSettings = TimerSettings.fromJson(extras!);
          return await _start(timerSettings);
        } catch (e) {
          throw ArgumentError(
            'Invalid timer settings for start action: $extras',
          );
        }
      case SoTimerHandlerCustomAction.playSound:
        try {
          final soundValue = extras!['sound'] as String;
          final sound = Sound.values.firstWhere(
            (s) => s.name == soundValue,
            orElse: () =>
                throw ArgumentError('Unknown sound value: $soundValue'),
          );
          return await _playSound(sound);
        } catch (e) {
          throw ArgumentError('Invalid sound for playSound action: $extras');
        }
      case SoTimerHandlerCustomAction.stopSound:
        return _stopSound();
    }
  }

  @override
  Future<void> play() async {
    if (_bgHandle != null && soloud.getIsValidVoiceHandle(_bgHandle!)) {
      soloud.setPause(_bgHandle!, false);
    }
    _lastPositionUpdateTime = DateTime.now();
    _startPositionTimer();
    _broadcastPlaybackState();
  }

  @override
  Future<void> pause() async {
    if (_bgHandle != null && soloud.getIsValidVoiceHandle(_bgHandle!)) {
      soloud.setPause(_bgHandle!, true);
    }
    _stopPositionTimer();
    _broadcastPlaybackState();
  }

  @override
  Future<void> stop() async {
    _sessionGeneration++;
    _stopPositionTimer();
    if (_bgHandle != null && soloud.getIsValidVoiceHandle(_bgHandle!)) {
      await soloud.stop(_bgHandle!);
    }
    _bgHandle = null;
    _lastPositionUpdateTime = null;
    _sessionDuration = Duration.zero;
    playbackState.add(
      PlaybackState(
        controls: [],
        processingState: AudioProcessingState.idle,
        playing: false,
        updatePosition: Duration.zero,
      ),
    );
  }

  // No BuildContext here, so the media session follows the system locale.
  TimerLocalizations _systemLocalizations() {
    final locale = PlatformDispatcher.instance.locale;
    final isSupported = TimerLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);
    return lookupTimerLocalizations(isSupported ? locale : const Locale('en'));
  }

  Future<void> _start(TimerSettings timerSettings) async {
    await stop();
    final generation = _sessionGeneration;
    bool cancelled() => generation != _sessionGeneration;

    // Load the silent background audio source once and reuse it across sessions.
    _bgSource ??= await soloud.loadAsset(Sound.none.assetPath, mode: .disk);
    if (cancelled()) return;
    _bgHandle = soloud.play(_bgSource!, looping: true);

    // Eagerly load the sounds this session will use so they're ready when cued.
    for (final sound in {
      timerSettings.startingSound,
      timerSettings.endingSound,
    }) {
      _soundSources[sound] ??= await soloud.loadAsset(sound.assetPath);
    }

    final artworkUri = await _getArtworkUri();
    // A stop() during setup already stopped the loop; don't reopen the media session.
    if (cancelled()) return;
    final l10n = _systemLocalizations();
    mediaItem.add(
      MediaItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: l10n.timerTitle,
        artist: AppInfo.name,
        album: l10n.timerMediaAlbum,
        duration: timerSettings.totalTime,
        artUri: artworkUri,
      ),
    );

    _lastPositionUpdateTime = DateTime.now();
    _sessionDuration = Duration.zero;
    _startPositionTimer();
    playbackState.add(
      PlaybackState(
        controls: [],
        systemActions: const {},
        processingState: AudioProcessingState.ready,
        playing: true,
        updatePosition: Duration.zero,
      ),
    );
  }

  Future<Uri?> _getArtworkUri() async {
    final cachedArtwork = _artworkUri;
    if (cachedArtwork != null) {
      final uri = await cachedArtwork;
      if (uri != null && await File.fromUri(uri).exists()) return uri;
    }

    final materialization = _materializeArtwork();
    _artworkUri = materialization;
    final uri = await materialization;
    if (uri == null && identical(_artworkUri, materialization)) {
      _artworkUri = null;
    }
    return uri;
  }

  Future<Uri?> _materializeArtwork() async {
    try {
      final bytes = await _assetBundle.load(Assets.timerSessionArtwork);
      final directory = await temporaryDirectoryProvider();
      final file = File('${directory.path}/timer_session_artwork.jpg');
      await file.writeAsBytes(
        bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
        flush: true,
      );
      return file.uri;
    } catch (e, stack) {
      logger.w(
        'Timer artwork unavailable; continuing without lock-screen artwork',
        error: e,
        stackTrace: stack,
      );
      return null;
    }
  }

  Future<void> _playSound(Sound sound) async {
    final generation = _soundGeneration;
    final source =
        _soundSources[sound] ?? await soloud.loadAsset(sound.assetPath);
    _soundSources[sound] = source;
    if (generation != _soundGeneration) return;

    final previous = _soundHandle;
    if (previous != null && soloud.getIsValidVoiceHandle(previous)) {
      await soloud.stop(previous);
    }
    _soundHandle = soloud.play(source);
  }

  /// Fades out the current cue and cancels any cue still loading.
  void _stopSound() {
    _soundGeneration++;
    final handle = _soundHandle;
    _soundHandle = null;
    if (handle != null) soloud.fadeOutAndStop(handle);
  }

  void _startPositionTimer() {
    _positionTimer?.cancel();
    _positionTimer = Timer.periodic(
      const Duration(milliseconds: 250),
      (_) => _onPositionTimerTick(),
    );
  }

  void _stopPositionTimer() {
    _positionTimer?.cancel();
    _positionTimer = null;
  }

  void _onPositionTimerTick() {
    final now = DateTime.now();
    if (_lastPositionUpdateTime != null) {
      _sessionDuration += now.difference(_lastPositionUpdateTime!);
    }
    _lastPositionUpdateTime = now;
    _broadcastPlaybackState();
  }

  void _broadcastPlaybackState() {
    final isPlaying =
        _bgHandle != null &&
        soloud.getIsValidVoiceHandle(_bgHandle!) &&
        !soloud.getPause(_bgHandle!);
    playbackState.add(
      PlaybackState(
        controls: [],
        systemActions: const {},
        processingState: AudioProcessingState.ready,
        playing: isPlaying,
        updatePosition: _sessionDuration,
      ),
    );
  }

  @override
  Future<void> click([MediaButton button = MediaButton.media]) async {
    // Disabled — handler does not react to media button clicks.
  }

  void close() {
    _sessionGeneration++;
    _soundGeneration++;
    _stopPositionTimer();
    if (_bgHandle != null &&
        soloud.isInitialized &&
        soloud.getIsValidVoiceHandle(_bgHandle!)) {
      soloud.stop(_bgHandle!);
    }
    _bgHandle = null;
    if (_soundHandle != null &&
        soloud.isInitialized &&
        soloud.getIsValidVoiceHandle(_soundHandle!)) {
      soloud.stop(_soundHandle!);
    }
    _soundHandle = null;
    if (soloud.isInitialized) {
      if (_bgSource != null) soloud.disposeSource(_bgSource!);
      for (final source in _soundSources.values) {
        soloud.disposeSource(source);
      }
    }
    _bgSource = null;
    _soundSources.clear();
  }
}
