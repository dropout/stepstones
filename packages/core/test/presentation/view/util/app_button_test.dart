import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<BorderSide> buildSubject(WidgetTester tester, {BorderSide? borderSide}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: borderSide == null
              ? const AppButton(text: 'Continue')
              : AppButton(text: 'Continue', borderSide: borderSide),
        ),
      ),
    );

    final container = tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    final decoration = container.decoration! as ShapeDecoration;
    return (decoration.shape as StadiumBorder).side;
  }

  testWidgets('has no border by default', (tester) async {
    expect(await buildSubject(tester), BorderSide.none);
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
