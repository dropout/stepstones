import 'package:material_ui/material_ui.dart';

/// Shrinks [child] while pressed and springs it back with a slight overshoot
/// on release.
///
/// Listens to raw pointer events, so the child's own tap handling is
/// unaffected.
class const PressScale({
  required final Widget child,
  final double pressedScale = 0.9,
  final Duration pressDuration = const Duration(milliseconds: 90),
  final Duration releaseDuration = const Duration(milliseconds: 320),
  super.key,
}) extends StatefulWidget {
  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> with SingleTickerProviderStateMixin {
  // Unbounded so the release curve can overshoot past 1.0.
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: 1.0,
  );

  TickerFuture? _press;

  void _onDown() {
    _press = _controller.animateTo(
      widget.pressedScale,
      duration: widget.pressDuration,
      curve: Curves.easeOut,
    );
  }

  void _onUp() {
    final press = _press;
    _press = null;
    // Let a quick tap finish shrinking first, otherwise there is no visible pop.
    if (press != null && _controller.isAnimating) {
      press.then((_) => _release());
    } else {
      _release();
    }
  }

  void _release() {
    _controller.animateTo(
      1.0,
      duration: widget.releaseDuration,
      curve: Curves.easeOutBack,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return widget.child;
    }
    return Listener(
      onPointerDown: (_) => _onDown(),
      onPointerUp: (_) => _onUp(),
      onPointerCancel: (_) => _onUp(),
      child: ScaleTransition(scale: _controller, child: widget.child),
    );
  }
}
