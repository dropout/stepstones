import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timer/src/presentation/view/timer_settings_history_sheet.dart';


class TimerSettingsHistoryButton extends StatelessWidget {
  final String profileId;

  const TimerSettingsHistoryButton({required this.profileId, super.key});

  void _onButtonTap(BuildContext context) {
    context.services.overlayService.showModalBottomSheet<void>(
      context,
      (_) => TimerSettingsHistorySheet(profileId: profileId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: () => _onButtonTap(context),
      child: const Material(
        shape: CircleBorder(),
        color: AppColors.buttonBackground,
        child: SizedBox.expand(
          child: Padding(
            padding: EdgeInsets.only(
              right: 2.0, // it's hard to center an icon in circle
            ),
            child: Icon(
              Icons.history,
              color: AppColors.buttonForeground,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}
