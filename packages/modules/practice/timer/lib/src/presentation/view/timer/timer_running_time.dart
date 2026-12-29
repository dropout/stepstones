import 'package:timer/src/domain/entity/timer_state_entity.dart';
import 'package:timer/src/domain/enum/timer_stage.dart';
import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';

class TimerRunningTime extends StatelessWidget {

  final TimerStateEntity timerState;

  const TimerRunningTime({
    required this.timerState,
    super.key,
  });

  String _getRemainingFormattedTime() {

    late int elapsedSeconds;
    late int totalSeconds;

    switch (timerState.timerStage) {
      case TimerStage.warmup:
        elapsedSeconds = timerState.elapsedWarmupTime.inSeconds;
        totalSeconds = timerState.timerSettings.warmup.inSeconds;
      case TimerStage.timer:
        elapsedSeconds = timerState.elapsedTime.inSeconds;
        totalSeconds = timerState.timerSettings.duration.inSeconds;
    }

    int remainingSeconds = totalSeconds - elapsedSeconds;

    int fullMinutes = (remainingSeconds / 60).floor();
    int remainderSeconds = (remainingSeconds % 60);

    String twoDigitMinutes = fullMinutes.toString().padLeft(2, "0");
    String twoDigitSeconds = remainderSeconds.toString().padLeft(2, "0");

    return '$twoDigitMinutes:$twoDigitSeconds';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 288,
      height: 288,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space16),
            // Durations of 100 minutes and more are wider than the circle.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _getRemainingFormattedTime(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: DesignSpec.bodyFontFamilyName,
                  fontWeight: FontWeight.w300,
                  fontSize: 96.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
