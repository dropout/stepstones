import 'package:core/src/presentation/design_spec.dart';
import 'package:core/src/presentation/view/util/pressable.dart';
import 'package:material_ui/material_ui.dart';

enum AppButtonSize {
  small(DesignSpec.buttonHeightSm),
  medium(DesignSpec.buttonHeightMd),
  large(DesignSpec.buttonHeightLg);

  const AppButtonSize(this.height);

  /// Minimum height; larger text scales still grow the button.
  final double height;
}

/// The app's stadium-shaped text button, pressed through [Pressable].
///
/// A null [onTap] disables it; [dimWhenDisabled] fades it, which status states
/// (saving, saved) turn off so they keep their colors.
class AppButton extends StatelessWidget {
  final String text;
  final Color fColor;
  final Color bColor;
  final void Function()? onTap;
  final AppButtonSize buttonSize;
  final BorderSide borderSide;
  final PressHaptic haptic;
  final bool dimWhenDisabled;

  const AppButton({
    required this.text,
    this.fColor = Colors.white,
    this.bColor = Colors.black,
    this.buttonSize = AppButtonSize.medium,
    this.borderSide = _defaultBorderSide,
    this.onTap,
    this.haptic = PressHaptic.tap,
    this.dimWhenDisabled = true,
    super.key,
  });

  const AppButton.small({
    required this.text,
    this.fColor = Colors.white,
    this.bColor = Colors.black,
    this.borderSide = _defaultBorderSide,
    this.onTap,
    this.haptic = PressHaptic.tap,
    this.dimWhenDisabled = true,
    super.key,
  }) : buttonSize = AppButtonSize.small;

  const AppButton.medium({
    required this.text,
    this.fColor = Colors.white,
    this.bColor = Colors.black,
    this.borderSide = _defaultBorderSide,
    this.onTap,
    this.haptic = PressHaptic.tap,
    this.dimWhenDisabled = true,
    super.key,
  }) : buttonSize = AppButtonSize.medium;

  const AppButton.large({
    required this.text,
    this.fColor = Colors.white,
    this.bColor = Colors.black,
    this.borderSide = _defaultBorderSide,
    this.onTap,
    this.haptic = PressHaptic.tap,
    this.dimWhenDisabled = true,
    super.key,
  }) : buttonSize = AppButtonSize.large;

  static const double _disabledOpacity = 0.5;
  static const BorderSide _defaultBorderSide = BorderSide(
    color: Colors.black,
    width: 3,
    strokeAlign: BorderSide.strokeAlignOutside,
  );

  @override
  Widget build(BuildContext context) {
    final (textStyle, horizontalPadding) = _buttonParams(context);
    final dimmed = onTap == null && dimWhenDisabled;
    return Pressable(
      onTap: onTap,
      haptic: haptic,
      // Every size is already sized on purpose; don't let small ones grow.
      minTapTarget: 0,
      child: AnimatedOpacity(
        duration: Durations.short4,
        opacity: dimmed ? _disabledOpacity : 1.0,
        child: AnimatedContainer(
          duration: Durations.short4,
          constraints: BoxConstraints(minHeight: buttonSize.height),
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          decoration: ShapeDecoration(
            shape: StadiumBorder(side: borderSide),
            color: bColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                textAlign: TextAlign.center,
                style: textStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }

  (TextStyle textStyle, double horizontalPadding) _buttonParams(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return switch (buttonSize) {
      AppButtonSize.small => (
        textTheme.labelMedium!.copyWith(color: fColor, fontWeight: FontWeight.w900),
        DesignSpec.space16,
      ),
      AppButtonSize.medium => (
        textTheme.titleMedium!.copyWith(color: fColor, fontWeight: FontWeight.w900),
        DesignSpec.space20,
      ),
      AppButtonSize.large => (
        textTheme.titleLarge!.copyWith(color: fColor, fontWeight: FontWeight.w900),
        DesignSpec.space32,
      ),
    };
  }
}
