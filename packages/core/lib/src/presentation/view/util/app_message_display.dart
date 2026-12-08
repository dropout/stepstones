import 'package:core/src/presentation/design_spec.dart';
import 'package:core/src/presentation/view/util/app_button.dart';
import 'package:core/src/presentation/view/util/bottom_action.dart';
import 'package:core/src/presentation/view/util/gap.dart';
import 'package:material_ui/material_ui.dart';

/// A centered message (empty states, confirmations) with an optional icon,
/// supporting text and action; errors use [AppErrorDisplay].
///
/// The default layout fills a screen and pins the action through
/// [BottomAction]; [compact] sizes to its content for sheets and cards and
/// places the action inline.
class const AppMessageDisplay({
  required final String headline,
  final String? text,
  final IconData? icon,
  final String? actionText,
  final VoidCallback? onAction,
  final bool compact = false,
  super.key,
}) extends StatelessWidget {
  /// Nothing to show yet, e.g. an empty history.
  const AppMessageDisplay.empty({
    required String headline,
    String? text,
    IconData? icon = Icons.info_rounded,
    String? actionText,
    VoidCallback? onAction,
    bool compact = false,
    Key? key,
  }) : this(
         headline: headline,
         text: text,
         icon: icon,
         actionText: actionText,
         onAction: onAction,
         compact: compact,
         key: key,
       );

  /// An operation finished successfully.
  const AppMessageDisplay.success({
    required String headline,
    String? text,
    IconData? icon = Icons.check_circle_rounded,
    String? actionText,
    VoidCallback? onAction,
    bool compact = false,
    Key? key,
  }) : this(
         headline: headline,
         text: text,
         icon: icon,
         actionText: actionText,
         onAction: onAction,
         compact: compact,
         key: key,
       );

  bool get _hasAction => actionText != null && onAction != null;

  @override
  Widget build(BuildContext context) {
    final content = _buildContent(context);
    if (compact) {
      return Padding(
        padding: const EdgeInsets.all(DesignSpec.space16),
        child: Center(child: content),
      );
    }

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(DesignSpec.space16),
            child: Center(child: content),
          ),
        ),
        if (_hasAction)
          BottomAction(
            child: AppButton.large(
              onTap: onAction,
              text: actionText!.toUpperCase(),
            ),
          ),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme.onSurface;
    final icon = this.icon;
    final text = this.text;

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, color: color, size: compact ? DesignSpec.space48 : DesignSpec.space64),
          Gap.medium(),
        ],
        Text(
          headline,
          textAlign: TextAlign.center,
          style: (compact ? textTheme.titleLarge : textTheme.headlineSmall)?.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (text != null) ...[
          const Gap(size: DesignSpec.space12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: (compact ? textTheme.bodyMedium : textTheme.bodyLarge)?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (compact && _hasAction) ...[
          Gap.large(),
          AppButton.medium(onTap: onAction, text: actionText!.toUpperCase()),
        ],
      ],
    );
  }
}
