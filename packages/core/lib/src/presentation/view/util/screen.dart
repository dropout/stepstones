import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

mixin ScreenHelperMixin {

  double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  double screenDiagonal(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return math.sqrt(size.width * size.width + size.height * size.height);
  }

  double wp(BuildContext context, double percent) =>
      screenWidth(context) * (percent / 100);

  double hp(BuildContext context, double percent) =>
      screenHeight(context) * (percent / 100);

  bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  EdgeInsets padding(BuildContext context) => MediaQuery.of(context).padding;

  EdgeInsets viewInsets(BuildContext context) =>
      MediaQuery.of(context).viewInsets;

  double safeHeight(BuildContext context) =>
      screenHeight(context) - padding(context).vertical;

  double shortestSide(BuildContext context) =>
      MediaQuery.of(context).size.shortestSide;

  bool isTablet(BuildContext context, {double threshold = 600}) =>
      shortestSide(context) >= threshold;
}
