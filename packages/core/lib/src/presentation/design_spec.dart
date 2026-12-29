import 'package:material_ui/material_ui.dart';

/// Contains design-related constants
/// and theming information for the application.

enum Breakpoint {
  /// 360.0
  xs(DesignSpec.breakpointXs),
  /// 480.0
  sm(DesignSpec.breakpointSm),
  /// 768.0
  md(DesignSpec.breakpointMd),
  /// 1024.0
  lg(DesignSpec.breakpointLg),
  /// 1280.0
  xl(DesignSpec.breakpointXl);

  const Breakpoint(this.value);

  final double value;
}

class DesignSpec {

  // Colors
  static const AppColors colors = AppColors();

  // Fonts
  static const String titleFontFamilyName = 'packages/assets/Bitter';
  static const String bodyFontFamilyName = 'packages/assets/OpenSans';

  // Responsive spacing and sizing
  static const double maxContentWidth = 480.0;

  // Spacing scale (4px grid), used for both gaps and padding; the name is the value.
  static const double space2 = 2.0;
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;
  static const double space96 = 96.0;
  static const double screenPadding = space16;

  // Bottom actions (see BottomAction): gap above the safe area or keyboard.
  static const double bottomActionInset = space16;
  static const double bottomActionHorizontalPadding = space20;

  // Border radius
  static const double borderRadiusSm = 4.0;
  static const double borderRadiusMd = 8.0;
  static const double borderRadiusLg = 16.0;

  // Circle sizes
  static const double circleSm = 48.0;
  static const double circleMd = 64.0;
  static const double circleLg = 96.0;
  static const double circleXl = 128.0;

  // Input fields
  static const double inputHeight = 48.0;

  // Button heights (AppButtonSize)
  static const double buttonHeightSm = 36.0;
  static const double buttonHeightMd = 48.0;
  static const double buttonHeightLg = 60.0;

  // Effects
  static const defaultBoxShadow = [
    BoxShadow(color: Colors.black26, offset: Offset(1, 2), blurRadius: 1.0),
  ];

  // Responsive breakpoints
  static const double breakpointXs = 360.0;
  static const double breakpointSm = 480.0;
  static const double breakpointMd = 768.0;
  static const double breakpointLg = 1024.0;
  static const double breakpointXl = 1280.0;

  static const List<Breakpoint> breakpoints = [
    Breakpoint.xs,
    Breakpoint.sm,
    Breakpoint.md,
    Breakpoint.lg,
    Breakpoint.xl,
  ];

  static Breakpoint breakpointForWidth(double width) {
    for (final breakpoint in breakpoints.reversed) {
      if (width >= breakpoint.value) {
        return breakpoint;
      }
    }
    return Breakpoint.xs;
  }

  ThemeData get themeData {
    ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.crimsonRed,
      surface: AppColors.backgroundPaper,
    );
    const titleStyle = TextStyle(fontFamily: DesignSpec.titleFontFamilyName);
    ThemeData themeData = ThemeData(
      fontFamily: DesignSpec.bodyFontFamilyName,
      textTheme: const TextTheme(
        displayLarge: titleStyle,
        displayMedium: titleStyle,
        displaySmall: titleStyle,
        headlineLarge: titleStyle,
        headlineMedium: titleStyle,
        headlineSmall: titleStyle,
        titleLarge: titleStyle,
      ),
      appBarTheme: AppBarTheme(
        foregroundColor: Colors.black,
        backgroundColor: AppColors.backgroundPaper,
        elevation: 0,
      ),
      colorScheme: colorScheme,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.black,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(dragHandleSize: Size(48, 4)),
    );
    return themeData;
  }
}

class AppColors {
  static const appWhite = Color(0xFFEEEEEE);

  static const gold = Color(0xFFEFBF04);
  static const charcoal = Color(0xFF4A4A4A);
  static const burgundy = Color(0xFF660033);
  static const navyBlue = Color(0xFF000080);
  static const parchment = Color(0xFFF1E9D2);

  static const ecru = Color(0xFFE0CD95);
  static const midnightBlue = Color(0xFF272757);
  static const armyGreen = Color(0xFF5D6532);
  static const lavender = Color(0xFFD3D3FF);
  static const mintGreen = Color(0xFFADEBB3);
  static const crimsonRed = Color(0xFFB22222);
  static const blushPink = Color(0xFFFF7782);

  static const Color backgroundPaper = Color(0xFFE0CD95);
  static const Color backgroundPaperLight = Color(0xFFF4EDD8);
  static const Color backgroundPaperDark = Color(0xFFD7BE75);

  static const Color red = Color(0xFFBB0A11);
  static const Color redAccent = Color(0xFFE4002B);
  static const Color splashColor = Colors.black;

  static const Color buttonForeground = backgroundPaperLight;
  static const Color buttonBackground = Colors.black;

  static const Color errorColor = Color(0xFFBA1B1A);

  const new();
}
