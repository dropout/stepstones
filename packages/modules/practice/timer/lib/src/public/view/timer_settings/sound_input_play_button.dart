import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timer/l10n/timer_localizations.dart';

class SoundInputPlayButton extends StatelessWidget {
  final Sound sound;
  final bool isPlaying;
  final VoidCallback onPressed;

  const SoundInputPlayButton({
    required this.sound,
    required this.isPlaying,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (sound == Sound.none) {
      return const SizedBox.shrink();
    }

    final localizations = TimerLocalizations.of(context);
    final semanticLabel = isPlaying ? localizations.soundPreviewStopLabel : localizations.soundPreviewPlayLabel;

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.backgroundPaperLight,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        key: ValueKey<String>(
          'sound_input_play_button_${sound.name}_${isPlaying ? 'stop' : 'play'}',
        ),
        iconSize: 36,
        icon: Icon(
          isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
          color: Colors.black,
          semanticLabel: semanticLabel,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
