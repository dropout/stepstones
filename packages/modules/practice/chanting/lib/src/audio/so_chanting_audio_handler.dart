import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:assets/assets.dart';
import 'package:audio_service/audio_service.dart';
import 'package:chanting/l10n/chanting_localizations.dart';
import 'package:chanting/src/audio/so_chanting_audio_resource_manager.dart';
import 'package:chanting/src/audio/so_chanting_playlist_manager.dart';
import 'package:chanting/src/audio/so_chanting_playback_reporter.dart';
import 'package:chanting/src/public/model/chant_local_resources.dart';
import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:path_provider/path_provider.dart';

enum SoLoudChantingAudioHandlerCustomAction { setup }

enum SoLoudChantingAudioHandlerCustomEvent { playlistCompleted }

/// Emitted when a chant plays to its natural end (not skipped).
class SoLoudChantingTrackCompletedEvent {
  final String mediaId;

  const SoLoudChantingTrackCompletedEvent(this.mediaId);
}

/// Bridges the OS media session with audio playback using flutter_soloud.
/// Manually manages a playlist since flutter_soloud has no built-in
/// playlist support.
class SoLoudChantingAudioHandler extends BaseAudioHandler {
  static const handlerId = 'SoLoudChantingAudioHandler';

  final SoLoud soloud;
  final BundledAssetFile _defaultArtwork;

  late final SoChantingAudioResourceManager _audioResourceManager;
  late final SoChantingPlaylistManager _playlistManager;
  late final SoChantingPlaybackReporter _playbackReporter;

  SoundHandle? _soundHandle;

  StreamSubscription<void>? _trackEndedSub;

  // Bumped by stop() so a setup or track load still in flight knows it was abandoned.
  int _stopGeneration = 0;

  SoLoudChantingAudioHandler({
    required this.soloud,
    SoChantingAudioResourceManager? audioResourceManager,
    SoChantingPlaylistManager? playlistManager,
    SoChantingPlaybackReporter? playbackReporter,
    AssetBundle? assetBundle,
    Future<Directory> Function() temporaryDirectoryProvider = getTemporaryDirectory,
  }) : _defaultArtwork = BundledAssetFile(
         assetKey: Assets.chantingSessionArtwork,
         fileName: 'chanting_session_artwork.jpg',
         temporaryDirectoryProvider: temporaryDirectoryProvider,
         assetBundle: assetBundle,
       ),
       assert(soloud.isInitialized, 'SoLoud instance must be initialized before creating the audio handler') {
    _audioResourceManager = audioResourceManager ?? SoLoudSoChantingAudioResourceManager(soloud: soloud);
    _playlistManager =
        playlistManager ?? SoChantingPlaylistManager(onCurrentIndexChanged: _audioResourceManager.invalidate);
    _playbackReporter =
        playbackReporter ??
        SoLoudSoChantingPlaybackReporter(
          playbackStateSink: playbackState.add,
          positionProvider: () => _soundHandle != null && soloud.getIsValidVoiceHandle(_soundHandle!)
              ? soloud.getPosition(_soundHandle!)
              : Duration.zero,
          playingProvider: () => _isPlaying,
          queueIndexProvider: () => _playlistManager.currentIndex >= 0 ? _playlistManager.currentIndex : null,
        );
  }

  @override
  Future<dynamic> customAction(String name, [Map<String, dynamic>? extras]) async {
    final action = SoLoudChantingAudioHandlerCustomAction.values.firstWhere(
      (e) => e.name == name,
      orElse: () => throw UnimplementedError('Unknown custom action: $name'),
    );
    switch (action) {
      case .setup:
        final resources = _parseSetupResources(extras);
        return setup(resources);
    }
  }

  List<ChantLocalResources> _parseSetupResources(Map<String, dynamic>? extras) {
    if (extras == null) {
      throw ArgumentError('Invalid extras for setup action');
    }
    try {
      final resourcesJson = extras['resources'] as String?;
      if (resourcesJson == null) return [];
      return (jsonDecode(resourcesJson) as List)
          .map((item) => ChantLocalResources.fromJson(item as Map<String, Object?>))
          .toList();
    } on FormatException {
      throw ArgumentError('Invalid extras for setup action');
    } on TypeError {
      throw ArgumentError('Invalid extras for setup action');
    } on ArgumentError {
      throw ArgumentError('Invalid extras for setup action');
    }
  }

  /// Loads all chants from local files into the playlist and returns the
  /// duration of the first track.
  ///
  /// A [stop] while setting up wins: the playlist is left empty and
  /// [Duration.zero] is returned.
  Future<Duration?> setup(List<ChantLocalResources> resources) async {
    final generation = _stopGeneration;
    await _clearPlaylist();

    // Guard against empty resources list
    if (resources.isEmpty) {
      return Duration.zero;
    }

    final l10n = _systemLocalizations();
    final entries = <SoChantingPlaylistEntry>[];
    for (final r in resources) {
      final chant = r.chant;
      final localPath = r.audioLocalPath;
      final file = File(localPath);
      if (!await file.exists()) {
        throw FileSystemException('Local audio file not found', localPath);
      }

      entries.add(
        SoChantingPlaylistEntry(
          source: r,
          mediaItem: MediaItem(
            id: chant.id,
            title: chant.name,
            artist: AppInfo.name,
            album: l10n.chantingTitle,
            duration: chant.length,
            artUri: await _artUriFor(r),
          ),
        ),
      );
    }

    await _playlistManager.setup(entries);
    if (generation != _stopGeneration) {
      await _playlistManager.clear();
      return Duration.zero;
    }

    final currentMediaItem = _playlistManager.currentMediaItem;
    if (currentMediaItem != null) {
      mediaItem.add(currentMediaItem);
      return currentMediaItem.duration;
    }
    return Duration.zero;
  }

  ChantingLocalizations _systemLocalizations() {
    final locale = PlatformDispatcher.instance.locale;
    final isSupported = ChantingLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);
    return lookupChantingLocalizations(isSupported ? locale : const Locale('en'));
  }

  /// The chant's cached cover, or the bundled default artwork when it is missing.
  Future<Uri?> _artUriFor(ChantLocalResources resources) async {
    final coverPath = resources.coverLocalPath;
    if (coverPath != null && await File(coverPath).exists()) return Uri.file(coverPath);
    return _defaultArtwork.uri();
  }

  @override
  Future<void> play() async {
    if (!_playlistManager.hasCurrent) {
      debugPrint('No track to play. Playlist is empty or index is invalid.');
      return;
    }
    // Guard against the case where the stop generation 
    // has changed before starting the device.
    final generation = _stopGeneration;
    await soloud.ensureAudioDeviceStarted();
    if (generation != _stopGeneration) return;
    if (_soundHandle != null && soloud.getIsValidVoiceHandle(_soundHandle!)) {
      soloud.setPause(_soundHandle!, false);
      _playbackReporter.start();
      _playbackReporter.emitCurrentState();
    } else {
      await _playCurrentTrack(generation);
    }
  }

  @override
  Future<void> pause() async {
    if (_soundHandle == null) return;
    if (soloud.getPause(_soundHandle!)) return; // already paused

    soloud.setPause(_soundHandle!, true);
    _playbackReporter.stop();
    _playbackReporter.emitCurrentState();
  }

  @override
  Future<void> seek(Duration position) async {
    if (_soundHandle == null || !soloud.getIsValidVoiceHandle(_soundHandle!)) {
      return;
    }
    soloud.seek(_soundHandle!, position);
    _playbackReporter.emitCurrentState();
  }

  @override
  Future<void> stop() async {
    _stopGeneration++;
    _trackEndedSub?.cancel();
    _trackEndedSub = null;

    if (_soundHandle != null && soloud.getIsValidVoiceHandle(_soundHandle!)) {
      await soloud.stop(_soundHandle!);
    }
    _soundHandle = null;
    _playbackReporter.stop();
    mediaItem.add(null);
    _playbackReporter.emitStopped();
  }

  @override
  Future<void> skipToPrevious() async {
    if (!_playlistManager.hasCurrent) return;
    final generation = _stopGeneration;
    final wasPlaying = _isPlaying;
    await _stopCurrentHandle();
    try {
      await _playlistManager.skipToPrevious();
    } on StateError catch (e) {
      debugPrint('Cannot skip to previous: ${e.message}');
      return;
    }
    _updateCurrentMediaItem();
    if (wasPlaying) {
      await _playCurrentTrack(generation);
    } else {
      _playbackReporter.emitCurrentState();
    }
  }

  @override
  Future<void> skipToNext() async {
    if (!_playlistManager.hasCurrent) return;
    final generation = _stopGeneration;
    final wasPlaying = _isPlaying;
    await _stopCurrentHandle();
    try {
      await _playlistManager.skipToNext();
    } on StateError catch (e) {
      debugPrint('Cannot skip to next: ${e.message}');
      return;
    }
    _updateCurrentMediaItem();
    if (wasPlaying) {
      await _playCurrentTrack(generation);
    } else {
      _playbackReporter.emitCurrentState();
    }
  }

  bool get _isPlaying {
    if (_soundHandle == null) return false;
    if (!soloud.getIsValidVoiceHandle(_soundHandle!)) return false;
    return !soloud.getPause(_soundHandle!);
  }

  /// Starts the current track unless [stop] was called after [generation] was read.
  Future<void> _playCurrentTrack(int generation) async {
    if (!_playlistManager.hasCurrent || generation != _stopGeneration) {
      return;
    }

    if (!_audioResourceManager.isLoaded) {
      _playbackReporter.emitLoading();
    }

    final currentEntry = _playlistManager.currentEntry;
    if (currentEntry == null) return;

    final source = await _audioResourceManager.load(currentEntry.source.audioLocalPath);
    if (generation != _stopGeneration) return;

    if (source != null) {
      _soundHandle = soloud.play(source);
      _playbackReporter.start();
      _playbackReporter.emitCurrentState();
      _trackEndedSub?.cancel();
      _trackEndedSub = source.allInstancesFinished.listen((_) {
        _onTrackEnded();
      });
    } else {
      debugPrint('Current source is null. Cannot play track.');
    }
  }

  Future<void> _onTrackEnded() async {
    final generation = _stopGeneration;
    _trackEndedSub?.cancel();
    _trackEndedSub = null;
    _soundHandle = null;
    _playbackReporter.stop();

    final completedId = _playlistManager.currentMediaItem?.id;
    if (completedId != null) {
      customEvent.add(SoLoudChantingTrackCompletedEvent(completedId));
    }

    try {
      await _playlistManager.skipToNext();
      _updateCurrentMediaItem();
      await _playCurrentTrack(generation); // already emits current state on success
    } on StateError {
      // StateError is thrown when there are no more tracks in the playlist.
      _playbackReporter.emitCompleted();
      customEvent.add(SoLoudChantingAudioHandlerCustomEvent.playlistCompleted);
    } catch (e) {
      debugPrint('Cannot skip to next: $e');
      _playbackReporter.emitCurrentState(); // error fallback only
    }
  }

  Future<void> _stopCurrentHandle() async {
    _trackEndedSub?.cancel();
    _trackEndedSub = null;
    if (_soundHandle != null && soloud.getIsValidVoiceHandle(_soundHandle!)) {
      await soloud.stop(_soundHandle!);
    }
    _playbackReporter.stop();
    _soundHandle = null;
  }

  void _updateCurrentMediaItem() {
    final item = _playlistManager.currentMediaItem;
    if (item == null) return;
    mediaItem.add(item);
  }

  Future<void> _clearPlaylist() async {
    await _stopCurrentHandle();
    await _playlistManager.clear();
  }

  @override
  Future<void> click([MediaButton button = MediaButton.media]) async {
    // Disabled — handler does not react to media button clicks.
  }

  void close() {
    _trackEndedSub?.cancel();
    _trackEndedSub = null;
    if (_soundHandle != null && soloud.isInitialized && soloud.getIsValidVoiceHandle(_soundHandle!)) {
      soloud.stop(_soundHandle!);
    }
    _soundHandle = null;
    _playbackReporter.stop();
    unawaited(_playlistManager.clear());
  }
}
