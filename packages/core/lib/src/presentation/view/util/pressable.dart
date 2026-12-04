import 'package:core/src/presentation/view/util/app_context.dart';
import 'package:core/src/presentation/view/util/press_scale.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Haptic played when a [Pressable] is tapped.
enum PressHaptic { tap, select, none }

/// The shared tappable surface: plays [haptic], shrinks via [PressScale]
/// and exposes button semantics.
///
/// The tappable area is at least [minTapTarget] on each side, centered on
/// [child]; the extra space takes part in layout, like Material's padded tap
/// targets. Pass 0 to size it to [child] alone.
///
/// A null [onTap] disables it: no haptic, no scale, no tap.
class const Pressable({
  required final Widget child,
  required final VoidCallback? onTap,
  final PressHaptic haptic = PressHaptic.tap,
  final bool scale = true,
  final double pressedScale = 0.95,
  final String? semanticLabel,
  final double minTapTarget = kMinInteractiveDimension,
  super.key,
}) extends StatelessWidget {
  bool get _enabled => onTap != null;

  // Fired on tap up, so taps cancelled by a drag or scroll stay silent.
  void _handleTap(BuildContext context) {
    switch (haptic) {
      case PressHaptic.tap:
        context.hapticsTap();
      case PressHaptic.select:
        context.services.hapticsService.select();
      case PressHaptic.none:
        break;
    }
    onTap!();
  }

  @override
  Widget build(BuildContext context) {
    Widget result = GestureDetector(
      // Opaque so taps on the tap target padding around [child] count.
      behavior: HitTestBehavior.opaque,
      onTap: _enabled ? () => _handleTap(context) : null,
      child: _TapTargetPadding(
        minSize: Size.square(minTapTarget),
        child: child,
      ),
    );
    if (scale && _enabled) {
      result = PressScale(pressedScale: pressedScale, child: result);
    }
    return Semantics(
      button: true,
      enabled: _enabled,
      label: semanticLabel,
      child: result,
    );
  }
}

/// Grows to at least [minSize] and centers [child], passing the incoming
/// constraints through unchanged (unlike [Align], which loosens them).
class _TapTargetPadding extends SingleChildRenderObjectWidget {
  const _TapTargetPadding({required this.minSize, super.child});

  final Size minSize;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTapTargetPadding(minSize);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderTapTargetPadding renderObject,
  ) {
    renderObject.minSize = minSize;
  }
}

class _RenderTapTargetPadding extends RenderShiftedBox {
  _RenderTapTargetPadding(this._minSize) : super(null);

  Size _minSize;

  set minSize(Size value) {
    if (_minSize == value) return;
    _minSize = value;
    markNeedsLayout();
  }

  Size _padded(Size childSize, BoxConstraints constraints) => constraints.constrain(
    Size(
      childSize.width > _minSize.width ? childSize.width : _minSize.width,
      childSize.height > _minSize.height ? childSize.height : _minSize.height,
    ),
  );

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final child = this.child;
    if (child == null) return constraints.constrain(_minSize);
    return _padded(child.getDryLayout(constraints), constraints);
  }

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.constrain(_minSize);
      return;
    }
    child.layout(constraints, parentUsesSize: true);
    size = _padded(child.size, constraints);
    (child.parentData! as BoxParentData).offset = Alignment.center.alongOffset(
      size - child.size as Offset,
    );
  }

  @override
  double computeMinIntrinsicWidth(double height) => _max(
    super.computeMinIntrinsicWidth(height),
    _minSize.width,
  );

  @override
  double computeMaxIntrinsicWidth(double height) => _max(
    super.computeMaxIntrinsicWidth(height),
    _minSize.width,
  );

  @override
  double computeMinIntrinsicHeight(double width) => _max(
    super.computeMinIntrinsicHeight(width),
    _minSize.height,
  );

  @override
  double computeMaxIntrinsicHeight(double width) => _max(
    super.computeMaxIntrinsicHeight(width),
    _minSize.height,
  );

  static double _max(double a, double b) => a > b ? a : b;
}
