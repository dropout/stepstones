import 'package:core/src/presentation/design_spec.dart';
import 'package:material_ui/material_ui.dart';

/// What a [BottomAction] does while the keyboard is open.
enum BottomActionKeyboard {
  /// Fades out, so it never covers a focused field.
  hide,

  /// Rides [DesignSpec.bottomActionInset] above the keyboard.
  lift,
}

/// Pins a screen's or sheet's primary action(s) to the bottom, always
/// [DesignSpec.bottomActionInset] above the safe area (or the keyboard).
///
/// Place it as the top layer of a [Stack] that fills the screen or sheet.
/// Scroll content beneath it should end with [BottomAction.spacer] or
/// [BottomAction.spacerSliver] so its last item can scroll clear of it.
/// [DefaultScreenSetup.bottomAction] does both.
class BottomAction extends StatelessWidget {
  const BottomAction({
    required this.child,
    this.keyboard = BottomActionKeyboard.hide,
    this.keyboardVisible,
    this.scrimColor,
    super.key,
  });

  final Widget child;
  final BottomActionKeyboard keyboard;

  /// Overrides keyboard detection; a [Scaffold] body sees no keyboard inset,
  /// so the screen around it has to report it.
  final bool? keyboardVisible;

  /// Fades the content behind the action into this color.
  final Color? scrimColor;

  static const double _scrimHeight = 160.0;

  /// Distance from the bottom edge to the bottom of the action.
  static double bottomOffset(BuildContext context) =>
      MediaQuery.viewInsetsOf(context).bottom + MediaQuery.paddingOf(context).bottom + DesignSpec.bottomActionInset;

  /// Padding for an action laid out inline at the end of a content-sized
  /// sheet, where a [Stack] overlay has nothing to pin to.
  static EdgeInsets inlinePadding(BuildContext context) => EdgeInsets.only(
    left: DesignSpec.bottomActionHorizontalPadding,
    right: DesignSpec.bottomActionHorizontalPadding,
    bottom: bottomOffset(context),
  );

  /// Space scroll content leaves at its end to clear an action of
  /// [actionHeight]; independent of the keyboard so the extent stays put.
  static double reservedHeight(
    BuildContext context, {
    double actionHeight = DesignSpec.buttonHeightLg,
  }) =>
      MediaQuery.viewPaddingOf(context).bottom +
      DesignSpec.bottomActionInset +
      actionHeight +
      DesignSpec.space16;

  static Widget spacer(
    BuildContext context, {
    double actionHeight = DesignSpec.buttonHeightLg,
  }) => SizedBox(height: reservedHeight(context, actionHeight: actionHeight));

  static Widget spacerSliver(
    BuildContext context, {
    double actionHeight = DesignSpec.buttonHeightLg,
  }) => SliverToBoxAdapter(child: spacer(context, actionHeight: actionHeight));

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = keyboardVisible ?? MediaQuery.viewInsetsOf(context).bottom > 0;
    final hidden = keyboard == BottomActionKeyboard.hide && isKeyboardOpen;
    final double bottom = switch (keyboard) {
      BottomActionKeyboard.lift => bottomOffset(context),
      BottomActionKeyboard.hide => MediaQuery.viewPaddingOf(context).bottom + DesignSpec.bottomActionInset,
    };

    Widget action = Padding(
      padding: EdgeInsets.only(
        left: DesignSpec.bottomActionHorizontalPadding,
        right: DesignSpec.bottomActionHorizontalPadding,
        bottom: bottom,
      ),
      child: child,
    );
    if (keyboard == BottomActionKeyboard.hide) {
      action = IgnorePointer(
        ignoring: hidden,
        child: AnimatedOpacity(
          // Vanish at once so the keyboard never slides over it.
          duration: hidden ? Duration.zero : Durations.short4,
          opacity: hidden ? 0.0 : 1.0,
          child: action,
        ),
      );
    }

    return Align(
      alignment: Alignment.bottomCenter,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          if (scrimColor case final color?)
            IgnorePointer(
              child: SizedBox(
                width: double.infinity,
                height: _scrimHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.8],
                      colors: [color.withValues(alpha: 0.0), color],
                    ),
                  ),
                ),
              ),
            ),
          action,
        ],
      ),
    );
  }
}
