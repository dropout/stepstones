import 'package:material_ui/material_ui.dart';

import 'package:core/src/presentation/design_spec.dart';
import 'package:core/src/presentation/view/util/pressable.dart';


/// A stadium-shaped dialog action, pressed through [Pressable].
///
/// A null [onPressed] disables and dims it.
class DialogButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  final Color backgroundColor;
  final Color foregroundColor;

  const DialogButton({
    required this.text,
    this.onPressed,
    this.backgroundColor = Colors.transparent,
    this.foregroundColor = Colors.black,
    super.key,
  });

  const DialogButton.primary({
    required this.text,
    this.onPressed,
    super.key,
  }) : backgroundColor = Colors.red,
       foregroundColor = Colors.white;

  const DialogButton.secondary({
    required this.text,
    this.onPressed,
    super.key,
  }) : backgroundColor = AppColors.backgroundPaper,
       foregroundColor = Colors.black;

  static const double _minHeight = 40.0;
  static const double _disabledOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onPressed,
      child: Opacity(
        opacity: onPressed == null ? _disabledOpacity : 1.0,
        child: Container(
          constraints: const BoxConstraints(minHeight: _minHeight),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSpec.space12,
            vertical: DesignSpec.space8,
          ),
          decoration: ShapeDecoration(
            shape: const StadiumBorder(),
            color: backgroundColor,
          ),
          child: Text(
            text.toUpperCase(),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: foregroundColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
