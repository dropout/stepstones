import 'package:chanting/src/domain/entity/chant_playback_state_entity.dart';
import 'package:chanting/src/domain/entity/chanting_state_entity.dart';
import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';

/// Displays transport controls and a non-seekable progress bar for audio playback.
/// Shows the current position and total duration of the chant, and allows
/// users to play/pause, skip tracks, and open the playlist.
class const PlayerControls({
  /// The current state of the chanting player
  required final ChantingStateEntity chantingState,

  /// Whether the "Next" button should be enabled.
  final bool isNextEnabled = true,

  /// Whether the "Previous" button should be enabled.
  final bool isPreviousEnabled = true,

  /// Callback invoked when the user presses the "Next" button.
  required final VoidCallback? onNextPressed,

  /// Callback invoked when the user presses the "Play/Pause" button.
  required final VoidCallback onPlayPausePressed,

  /// Callback invoked when the user presses the "Previous" button.
  required final VoidCallback? onPreviousPressed,

  /// Callback invoked when the user presses the "Playlist" button.
  required final VoidCallback onPlaylistPressed,

  /// Whether to show the progress bar above the controls.
  final bool showProgressBar = true,

  /// Whether to show the current position and total duration text.
  final bool showTime = true,

  super.key,
}) extends StatelessWidget {
  static const double iconSize = 32.0;

  Duration get position => chantingState.latencyCompensatedPosition;
  Duration get duration => chantingState.currentTrackDuration;
  bool get isPlaying => chantingState.playbackState.playing == true;

  @override
  Widget build(BuildContext context) {
    final Duration safeDuration = duration < Duration.zero
        ? Duration.zero
        : duration;
    final Duration safePosition = position < Duration.zero
        ? Duration.zero
        : position > safeDuration
        ? safeDuration
        : position;

    final double maxMs = safeDuration.inMilliseconds.toDouble();
    final double currentMs = safePosition.inMilliseconds.toDouble();

    final TextStyle? timeTextStyle = context.theme.textTheme.titleMedium
        ?.copyWith(
          fontFamily: DesignSpec.condensedFontFamilyName,
          color: AppColors.appWhite,
          fontWeight: FontWeight.bold,
        );

    final mediaItem = chantingState.mediaItem;
    final title = mediaItem?.title ?? '';
    final playlistLength = chantingState.playlist.isNotEmpty
        ? chantingState.playlist.length
        : chantingState.chantResources.length;
    final queueIndex = chantingState.currentIndex;
    final queueMatchesMedia =
        queueIndex >= 0 &&
        queueIndex < chantingState.playlist.length &&
        chantingState.playlist[queueIndex].chantId == mediaItem?.id;
    final mediaIndex = mediaItem == null
        ? -1
        : chantingState.playlist.indexWhere(
            (item) => item.chantId == mediaItem.id,
          );
    final currentIndex = queueMatchesMedia
        ? queueIndex
        : mediaIndex >= 0
        ? mediaIndex
        : queueIndex;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AnimatedSize(
          key: const ValueKey<String>('player-title-info-area'),
          duration: Durations.medium2,
          curve: Curves.easeInOut,
          alignment: Alignment.bottomCenter,
          child: AnimatedSwitcher(
            key: const ValueKey<String>('player-title-info-switcher'),
            duration: Durations.medium2,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.15),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: title.isEmpty
                ? const SizedBox.shrink(
                    key: ValueKey<String>('player-title-info-empty'),
                  )
                : _PlayerTitleInfo(
                    key: ValueKey<(String?, String, int, int)>((
                      mediaItem?.id,
                      title,
                      currentIndex,
                      playlistLength,
                    )),
                    title: title,
                    currentIndex: currentIndex,
                    playlistLength: playlistLength,
                  ),
          ),
        ),

        if (showProgressBar)
          Padding(
            padding: const EdgeInsets.only(
              left: DesignSpec.space16,
              right: DesignSpec.space16,
              top: DesignSpec.space8,
              bottom: DesignSpec.space8,
            ),
            child: LinearProgressIndicator(
              value: maxMs == 0 ? 0 : currentMs / maxMs,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.appWhite),
            ),
          ),
        if (showTime)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space16),
            child: Row(
              children: <Widget>[
                Text(
                  safePosition.formatMss(),
                  textAlign: TextAlign.start,
                  style: timeTextStyle,
                ),
                const Spacer(),
                Text(
                  safeDuration.formatMss(),
                  textAlign: TextAlign.end,
                  style: timeTextStyle,
                ),
              ],
            ),
          ),
        Gap.medium(),
        buildControlsRow(context),
      ],
    );
  }

  Widget buildControlsRow(BuildContext context) {
    final isLoading = _isLoading();
    return Row(
      children: [
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            IconButton(
              iconSize: PlayerControls.iconSize,
              onPressed: isPreviousEnabled ? onPreviousPressed : null,
              icon: const Icon(Icons.skip_previous_rounded),
              color: isPreviousEnabled ? AppColors.appWhite : Colors.white54,
            ),
            Gap.small(),
            PlayPauseButton(
              isLoading: isLoading,
              playbackState: chantingState.playbackState,
              onPressed: onPlayPausePressed,
            ),
            Gap.small(),
            IconButton(
              iconSize: PlayerControls.iconSize,
              onPressed: isNextEnabled ? onNextPressed : null,
              icon: const Icon(Icons.skip_next_rounded),
              color: isNextEnabled ? AppColors.appWhite : Colors.white54,
            ),
          ],
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                iconSize: PlayerControls.iconSize,
                onPressed: onPlaylistPressed,
                icon: const Icon(Icons.playlist_play_rounded),
                color: AppColors.appWhite,
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool _isLoading() {
    if (chantingState.loadingState == .processing) {
      return true;
    }
    return switch (chantingState.playbackState.processingState) {
      ChantPlaybackProcessingState.loading => true,
      ChantPlaybackProcessingState.buffering => true,
      _ => false,
    };
  }
}

class _PlayerTitleInfo extends StatelessWidget {
  const _PlayerTitleInfo({
    required this.title,
    required this.currentIndex,
    required this.playlistLength,
    super.key,
  });

  final String title;
  final int currentIndex;
  final int playlistLength;

  @override
  Widget build(BuildContext context) {
    final titleStyle = context.theme.textTheme.titleMedium?.copyWith(
      fontFamily: DesignSpec.condensedFontFamilyName,
      color: AppColors.appWhite,
      fontWeight: FontWeight.bold,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space16),
      child: Row(
        crossAxisAlignment: .end,
        children: <Widget>[
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.left,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: titleStyle,
            ),
          ),
          if (playlistLength > 0) ...<Widget>[
            Gap.small(),
            Text(
              '${currentIndex + 1} / $playlistLength',
              textAlign: TextAlign.center,
              style: titleStyle,
            ),
          ],
        ],
      ),
    );
  }
}

/// Circular play/pause button that can show a loading spinner.
class PlayPauseButton extends StatelessWidget {
  const PlayPauseButton({
    required this.playbackState,
    required this.onPressed,
    required this.isLoading,
    super.key,
    this.backgroundColor = AppColors.red,
    this.iconColor = AppColors.appWhite,
    this.size = 48,
    this.disableWhileLoading = true,
  });

  final ChantPlaybackStateEntity playbackState;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;
  final double size;
  final bool disableWhileLoading;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? resolvedOnPressed = disableWhileLoading && isLoading
        ? null
        : onPressed;

    return IconButton.filled(
      iconSize: size,
      onPressed: resolvedOnPressed,
      style: IconButton.styleFrom(backgroundColor: backgroundColor),
      icon: AnimatedSwitcher(
        duration: Durations.medium1,
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) {
          return ScaleTransition(
            scale: animation,
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        child: isLoading
            ? SizedBox(
                key: const ValueKey<String>('loading'),
                width: size,
                height: size,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                ),
              )
            : Icon(
                key: ValueKey<bool?>(playbackState.playing),
                playbackState.playing == true
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                color: iconColor,
              ),
      ),
    );
  }
}
