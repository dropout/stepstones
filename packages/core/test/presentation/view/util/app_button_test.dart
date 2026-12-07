import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<BorderSide> buildSubject(WidgetTester tester, {BorderSide? borderSide}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppButton(
            text: 'Continue',
            borderSide:
                borderSide ??
                const BorderSide(
                  color: Colors.black,
                  width: 3,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
          ),
        ),
      ),
    );

    final container = tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    final decoration = container.decoration! as ShapeDecoration;
    return (decoration.shape as StadiumBorder).side;
  }

  testWidgets('uses the existing border by default', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppButton(text: 'Continue'),
        ),
      ),
    );

    final container = tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    final decoration = container.decoration! as ShapeDecoration;

    expect(
      (decoration.shape as StadiumBorder).side,
      const BorderSide(
        color: Colors.black,
        width: 3,
        strokeAlign: BorderSide.strokeAlignOutside,
      ),
    );
  });

  testWidgets('uses the configured border side', (tester) async {
    const borderSide = BorderSide(
      color: Colors.red,
      width: 1.5,
      strokeAlign: BorderSide.strokeAlignInside,
    );

    expect(await buildSubject(tester, borderSide: borderSide), borderSide);
  });
}
