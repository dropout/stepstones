import 'package:core/src/domain/enum/processing_state.dart';
import 'package:core/src/presentation/view/util/app_button.dart';
import 'package:core/src/presentation/view/util/app_context.dart';
import 'package:core/src/presentation/view/util/pressable.dart';
import 'package:material_ui/material_ui.dart';

/// An [AppButton] that follows a [ProcessingState]: tappable when idle or
/// after an error, inert while processing, green once completed.
///
/// Each state's label defaults to a generic continue / processing / done text.
/// It plays no haptic of its own, as [onTap] usually answers with tap or error
/// feedback after validating.
class ProcessingActionButton extends StatelessWidget {
  const ProcessingActionButton({
    required this.state,
    required this.onTap,
    this.label,
    this.processingLabel,
    this.completedLabel,
    this.buttonSize = AppButtonSize.large,
    this.haptic = PressHaptic.none,
    super.key,
  });

  final ProcessingState state;
  final VoidCallback onTap;

  /// Idle and error label.
  final String? label;
  final String? processingLabel;
  final String? completedLabel;
  final AppButtonSize buttonSize;
  final PressHaptic haptic;

  @override
  Widget build(BuildContext context) {
    final l10n = context.coreL10n;
    final text = switch (state) {
      ProcessingState.idle || ProcessingState.error => label ?? l10n.processingActionButtonIdle.toUpperCase(),
      ProcessingState.processing => processingLabel ?? l10n.processingActionButtonProcessing.toUpperCase(),
      ProcessingState.completed => completedLabel ?? l10n.processingActionButtonCompleted.toUpperCase(),
    };
    final tappable = state == ProcessingState.idle || state == ProcessingState.error;
    return AppButton(
      text: text,
      buttonSize: buttonSize,
      haptic: haptic,
      onTap: tappable ? onTap : null,
      dimWhenDisabled: false,
      bColor: state == ProcessingState.completed ? Colors.green.shade600 : Colors.black,
    );
  }
}
