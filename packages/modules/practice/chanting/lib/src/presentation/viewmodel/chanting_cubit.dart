import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chanting/src/data/mapper/chant_playlist_item_mapper.dart';
import 'package:chanting/src/domain/entity/chant_playback_state_entity.dart';
import 'package:chanting/src/domain/entity/chant_track_entity.dart';

import 'package:core/core.dart';
import 'package:chanting/src/domain/entity/caching_progress_entity.dart';
import 'package:chanting/src/domain/entity/chanting_state_entity.dart';
import 'package:chanting/src/domain/service/chanting_audio_service.dart';
import 'package:chanting/src/domain/usecase/complete_chanting_use_case.dart';
import 'package:chanting/src/domain/usecase/load_lyrics_use_case.dart';
import 'package:chanting/src/domain/usecase/playback_state_change_use_case.dart';
import 'package:chanting/src/domain/usecase/start_chanting_use_case.dart';
import 'package:chanting/src/public/model/chanting_settings.dart';

/// Cubit responsible for managing the state of the chanting player, including
/// loading chants, controlling playback, and synchronizing lyrics display.
class ChantingCubit({
  // Services
  required final SessionNavigator sessionNavigator,
  required final ChantingSettings chantingSettings,
  required final ChantingAudioService audioService,
  required final CrashlyticsService crashlyticsService,

  // Use cases
  required final StartChantingUseCase startChantingUseCase,
  required final LoadLyricsUseCase loadLyricsUseCase,
  required final PlaybackStateChangeUseCase playbackStateChangeUseCase,
  required final CompleteChantingUseCase completeChantingUseCase,
}) extends Cubit<ChantingStateEntity> with LoggerMixin {
  // Stream subscriptions for audio service events
  StreamSubscription<ChantPlaybackStateEntity>? _playbackStateSub;
  StreamSubscription<ChantTrackEntity?>? _mediaItemSub;
  StreamSubscription? _playlistCompletedSub;
  StreamSubscription<String>? _chantCompletedSub;
  StreamSubscription? _audioRouteChangeSub;
  StreamSubscription<CachingProgressEntity>? _cachingSub;
  Completer<void>? _cachingDone;

  // Guards against navigating to the completed screen twice.
  bool _sessionEnded = false;
  bool _resumeAfterExitPrompt = false;
  int _lyricsRequestId = 0;

  this
    : super(
        ChantingStateEntity(
          playlist: chantingSettings.selectedChants.map((item) => item.toDomain()).toList(growable: false),
          playbackState: audioService.playbackState,
        ),
      ) {
    _init();
  }

  /// Initializes the cubit by setting up stream subscriptions
  Future<void> _init() async {
    try {
      _audioRouteChangeSub = audioService.audioRouteChangeStream.listen((_) {
        _updateOutputLatency();
      });

      _playbackStateSub = audioService.playbackStateStream.listen(_onPlaybackStateChanged);
      _mediaItemSub = audioService.mediaItemStream.listen(_onMediaItemChanged);
      _playlistCompletedSub = audioService.playlistCompletedStream.listen(_onPlaylistCompleted);
      _chantCompletedSub = audioService.chantCompletedStream.listen(_onChantCompleted);
      _updateOutputLatency();
    } catch (e, st) {
      // emit(state.copyWith(playbackState: AudioPlaybackState.error));
      crashlyticsService.recordError(exception: e, stackTrace: st, reason: 'Error initializing ChantingCubit');
    }
  }

  /// Sets up the chanting session by caching chants to local storage and
  /// preparing the audio service.
  Future<void> start() async {
    try {
      emit(state.copyWith(loadingState: .processing));
      final prepared = startChantingUseCase.execute(
        state.playlist.map((e) => e.chantId).toList(growable: false),
        isCancelled: () => isClosed,
      );

      // Update the state with caching progress as it occurs
      final done = _cachingDone = Completer<void>();
      _cachingSub = prepared.listen(
        (progress) {
          if (isClosed) return;
          emit(
            state.copyWith(
              cachingProgress: progress,
              chantResources: progress.results.map((r) => r.localResources).toList(),
            ),
          );
        },
        onError: (Object e, StackTrace st) {
          if (!done.isCompleted) done.completeError(e, st);
        },
        onDone: () {
          if (!done.isCompleted) done.complete();
        },
        cancelOnError: true,
      );
      await done.future;

      if (!isClosed) {
        emit(state.copyWith(loadingState: .completed, startTime: DateTime.now()));
      }

      // logger.t('Chanting setup complete with ${resources.length} chants');
    } catch (e, st) {
      if (!isClosed) emit(state.copyWith(loadingState: .error));
      audioService.stop();
      crashlyticsService.recordError(exception: e, stackTrace: st, reason: 'Error setting up chants: ${e.toString()}');
    }
  }

  Future<void> _loadLyricsForChant(String chantId, int requestId) async {
    try {
      final lyricsDocument = await loadLyricsUseCase.execute(chantId, state);
      if (isClosed || requestId != _lyricsRequestId) return;

      final activeLineIndex = lyricsDocument.getExactLineIndex(state.latencyCompensatedPosition);
      emit(
        state.copyWith(
          lyricsLoadingState: ProcessingState.completed,
          lyricsDocument: lyricsDocument,
          activeLineIndex: activeLineIndex < 0 ? 0 : activeLineIndex,
        ),
      );
    } catch (e, st) {
      crashlyticsService.recordError(exception: e, stackTrace: st, reason: 'Error loading lyrics for chant $chantId');
      if (!isClosed && requestId == _lyricsRequestId) {
        emit(state.copyWith(lyricsLoadingState: ProcessingState.error));
      }
    }
  }

  /// Calculates the active lyrics line index based on the current position.
  void _playbackPositionUpdate(Duration position) {
    final activeLineIndex = state.lyricsDocument?.getExactLineIndex(position) ?? 0;

    // If position falls between two lines,
    // keep the line index unchanged until the next line is active
    if (activeLineIndex >= 0) {
      emit(state.copyWith(activeLineIndex: activeLineIndex));
    }
  }

  void _onPlaybackStateChanged(ChantPlaybackStateEntity pbState) {
    emit(playbackStateChangeUseCase.execute(state, pbState));

    // Only update while playing
    if (pbState.playing) {
      _playbackPositionUpdate(state.latencyCompensatedPosition);
    }
  }

  void _onChantCompleted(String chantId) {
    emit(state.withChantCompleted(chantId, clock.now()));
  }

  void _onPlaylistCompleted(_) async {
    if (_sessionEnded) return;
    _sessionEnded = true;
    try {
      logger.t('Playlist completed');
      final result = await completeChantingUseCase.execute(state);
      _recordPublishError(result);
      emit(result.state);

      // Navigate to the session completed screen with the completed session data
      logger.t('Navigating to session completed screen');
      sessionNavigator.navigateToSessionCompletedScreen(
        sessionId: result.sessionId,
        startTime: result.startTime,
        endTime: result.endTime,
        duration: result.duration,
        sessionType: .chanting,
        completedChantIds: result.completedChantIds,
        // destroys current view,
        // ensures screen dispose is called and wakelock disabled
        // doesnt make sense to go back to chantingview after finish
        navigationType: .go,
      );
    } catch (e, st) {
      crashlyticsService.recordError(exception: e, stackTrace: st, reason: 'Error completing chanting session');
    }
  }

  /// Ends the session early, logging only the finished chants.
  Future<void> finishEarly() async {
    if (_sessionEnded || !state.hasCompletedChants) return;
    _sessionEnded = true;
    try {
      await audioService.pause();
      final session = await completeChantingUseCase.execute(state);
      _recordPublishError(session);
      logger.t('Finishing session early with ${session.completedChantIds.length} chants');
      await sessionNavigator.navigateToSessionCompletedScreen(
        sessionId: session.sessionId,
        startTime: session.startTime,
        endTime: session.endTime,
        duration: session.duration,
        sessionType: .chanting,
        completedChantIds: session.completedChantIds,
        navigationType: .go,
      );
    } catch (e, st) {
      _sessionEnded = false;
      crashlyticsService.recordError(exception: e, stackTrace: st, reason: 'Error finishing chanting session early');
    }
  }

  void _recordPublishError(CompletedChantingSession result) {
    final error = result.publishError;
    if (error == null) return;
    crashlyticsService.recordError(
      exception: error,
      stackTrace: result.publishStackTrace,
      reason: 'Error publishing chanting session completed event',
    );
  }  

  /// Pauses playback while the exit prompt is shown.
  Future<void> pauseForExitPrompt() async {
    _resumeAfterExitPrompt = state.playbackState.playing;
    if (_resumeAfterExitPrompt) await pause();
  }

  /// Resumes playback if it was playing before the exit prompt.
  Future<void> resumeAfterExitPrompt() async {
    final shouldResume = _resumeAfterExitPrompt;
    _resumeAfterExitPrompt = false;
    if (shouldResume && !_sessionEnded && !isClosed) await play();
  }

  void _onMediaItemChanged(ChantTrackEntity? mediaItem) {
    final requestId = ++_lyricsRequestId;
    emit(
      state.copyWith(
        mediaItem: mediaItem,
        activeLineIndex: 0,
        lyricsDocument: null,
        lyricsLoadingState: ProcessingState.processing,
      ),
    );
    if (mediaItem == null) return;
    logger.t('Media item changed: ${mediaItem.title}');
    unawaited(_loadLyricsForChant(mediaItem.id, requestId));
  }

  /// When using a Bluetooth headset, we need to account for the output latency
  /// to keep the lyrics in sync with the audio.
  void _updateOutputLatency() async {
    final latency = await audioService.outputLatency;
    emit(state.copyWith(outputLatency: latency));
    logger.t('Output latency updated: ${latency.inMilliseconds} ms');
  }

  /// Start/resume playback.
  /// Updates the output latency before playing to ensure lyrics stay in sync.
  Future<void> play() async {
    _updateOutputLatency();
    return audioService.play();
  }

  /// Pause playback.
  Future<void> pause() => audioService.pause();

  /// Seeks to the specified position in the current chant.
  Future<void> seek(Duration position) async {
    await audioService.seek(position);
    logger.t('Seek to position: ${position.formatHHMMSSmm()}');
  }

  /// Seeks to the start of the specified lyrics line index.
  Future<void> seekToLine(int lineIndex) async {
    final targetPosition = state.lyricsDocument?.lines[lineIndex].start;
    if (targetPosition != null && lineIndex != state.activeLineIndex) {
      emit(state.copyWith(activeLineIndex: lineIndex));
      // emit(state.copyWith(playbackState: state.playbackState.copyWith(updatePosition: targetPosition)));
      seek(targetPosition);
    } else {
      // logger.w('Attempted to seek to line index $lineIndex, but it is out of bounds');
    }
  }

  /// Moves to the previous track in the playlist,
  /// or restarts the current track if it's the first track
  Future<void> prev() => audioService.prev();

  /// Moves to the next track in the playlist, if not already at the last track.
  Future<void> next() => audioService.next();

  @override
  Future<void> close() {
    // Cancel all subscriptions
    // Order is important!
    _mediaItemSub?.cancel();
    _playbackStateSub?.cancel();
    _playlistCompletedSub?.cancel();
    _chantCompletedSub?.cancel();
    _audioRouteChangeSub?.cancel();
    _cachingSub?.cancel();

    // Unblocks start(), which would otherwise wait on a cancelled stream.
    if (_cachingDone?.isCompleted == false) _cachingDone!.complete();

    // Stop audio
    audioService.stop();
    return super.close();
  }
}
