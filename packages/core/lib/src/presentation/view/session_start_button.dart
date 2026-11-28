import 'dart:ui';

import 'package:assets/assets.dart';
import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_shaders/flutter_shaders.dart';
import 'package:vector_math/vector_math.dart' as vm;

class SessionStartButton extends StatefulWidget {
  final void Function() onTap;
  final Color colorA;
  final Color colorB;
  final Color textColor;

  /// Animation speed multiplier for the silk shader.
  final double speed;

  /// Swirl size multiplier: above 1 enlarges, below 1 shrinks.
  final double swirlScale;

  /// How far [colorA] is darkened toward black for the deep folds (0-1).
  final double darkShade;

  const SessionStartButton({
    required this.onTap,
    this.colorA = AppColors.red,
    this.colorB = AppColors.redAccent,
    this.textColor = AppColors.buttonForeground,
    this.speed = 0.25,
    this.swirlScale = 3.0,
    this.darkShade = 0.25,
    super.key,
  });

  @override
  State<SessionStartButton> createState() => _SessionStartButtonState();
}

class _SessionStartButtonState extends State<SessionStartButton>
    with SingleTickerProviderStateMixin {
  // shader animation
  late final AnimationController _animationController;
  late final int _startTime;
  double get _elapsedTimeInSeconds =>
      (DateTime.now().millisecondsSinceEpoch - _startTime) / 1000;

  @override
  void initState() {
    _startTime = DateTime.now().millisecondsSinceEpoch;
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _animationController.repeat();

    super.initState();
  }

  Widget buildBg(BuildContext context) {
    if (!ShaderRenderingScope.isEnabled(context)) {
      return DecoratedBox(
        decoration: ShapeDecoration(
          shape: const StadiumBorder(),
          color: widget.colorA,
        ),
      );
    }

    final shader = context.services.shaderService.shader(
      Assets.shaderSilkFlow,
    );

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (BuildContext context, _) {
          return CustomPaint(
            painter: ShaderPainter(
              colorA: widget.colorA,
              colorB: widget.colorB,
              speed: widget.speed,
              swirlScale: widget.swirlScale,
              darkShade: widget.darkShade,
              shader: shader,
              time: _elapsedTimeInSeconds,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: StadiumBorder(), 
        color: AppColors.crimsonRed,
      ),
      child: Stack(
        children: [
          // Background shape with silk_flow shader
          // Positioned.fill will make the size of its child the same as its
          // siblings size, which is in this case the padding with text
          Positioned.fill(child: buildBg(context)),

          // Text
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSpec.space32,
              vertical: DesignSpec.space16,
            ),
            child: Text(
              context.coreL10n.startTimerButtonText.toUpperCase(),
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: widget.textColor,
                fontWeight: FontWeight.w900,
                fontSize: 24,
              ),
            ),
          ),

          // Inkwell effect
          Positioned.fill(
            child: Material(
              shape: const StadiumBorder(),
              color: Colors.transparent,
              child: InkWell(
                customBorder: const StadiumBorder(),
                onTap: widget.onTap,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}

class ShaderPainter extends CustomPainter {
  final FragmentShader shader;
  final double time;
  final Color colorA;
  final Color colorB;
  final double speed;
  final double swirlScale;
  final double darkShade;
  late final Paint _paint;

  ShaderPainter({
    required this.shader,
    required this.time,
    required this.colorA,
    required this.colorB,
    required this.speed,
    required this.swirlScale,
    required this.darkShade,
  }) {
    _paint = Paint()..shader = shader;
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Deep folds of the silk get a darkened shade of the primary color.
    final colorDark = Color.lerp(colorA, Colors.black, darkShade)!;

    shader.setFloatUniforms((setter) {
      setter.setVector(vm.Vector2(size.width, size.height));
      setter.setFloat(time);
      setter.setFloat(speed);
      setter.setFloat(swirlScale);
      setter.setVectors([
        vm.Vector3(colorDark.r, colorDark.g, colorDark.b),
        vm.Vector3(colorA.r, colorA.g, colorA.b),
        vm.Vector3(colorB.r, colorB.g, colorB.b),
      ]);
    });

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(size.height / 2),
      ),
      _paint,
    );
  }

  @override
  bool shouldRepaint(ShaderPainter oldDelegate) =>
      shader != oldDelegate.shader ||
      time != oldDelegate.time ||
      speed != oldDelegate.speed ||
      swirlScale != oldDelegate.swirlScale ||
      darkShade != oldDelegate.darkShade ||
      colorA != oldDelegate.colorA ||
      colorB != oldDelegate.colorB;
}

class StartButtonText extends LeafRenderObjectWidget {
  final TextSpan buttonText;

  const StartButtonText({required this.buttonText, super.key}) : super();

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderStartButtonText(buttonText: buttonText);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderStartButtonText renderObject,
  ) {
    renderObject.buttonText = buttonText;
  }
}

class RenderStartButtonText extends RenderBox {
  TextSpan _buttonText;
  late final TextPainter _buttonTextPainter;

  RenderStartButtonText({required TextSpan buttonText})
    : _buttonText = buttonText {
    _buttonTextPainter = TextPainter(
      text: buttonText,
      textDirection: TextDirection.ltr,
    )..layout();
  }

  TextSpan get buttonText => _buttonText;
  set buttonText(TextSpan text) {
    if (_buttonTextPainter.text != text) {
      _buttonTextPainter.text = text;
      _buttonTextPainter.layout();
      _buttonText = text;
      markNeedsLayout();
    }
  }

  @override
  void performLayout() {
    _buttonTextPainter.layout();

    size = Size(_buttonTextPainter.width, _buttonTextPainter.height);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    _buttonTextPainter.paint(
      context.canvas,
      offset.translate((size.width - _buttonTextPainter.width) / 2, .0),
    );
  }
}
