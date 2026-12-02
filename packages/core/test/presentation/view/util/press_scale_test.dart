import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const buttonKey = Key('button');

  Widget buildSubject({bool disableAnimations = false, VoidCallback? onTap}) {
    return MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: Center(
          child: PressScale(
            child: GestureDetector(
              onTap: onTap,
              child: const ColoredBox(
                color: Colors.black,
                child: SizedBox.square(key: buttonKey, dimension: 48),
              ),
            ),
          ),
        ),
      ),
    );
  }

  double currentScale(WidgetTester tester) => tester
      .widget<ScaleTransition>(
        find.descendant(
          of: find.byType(PressScale),
          matching: find.byType(ScaleTransition),
        ),
      )
      .scale
      .value;

  group('PressScale', () {
    testWidgets('shrinks while pressed', (tester) async {
      await tester.pumpWidget(buildSubject());

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(buttonKey)),
      );
      await tester.pumpAndSettle();

      expect(currentScale(tester), closeTo(0.9, 0.001));
      await gesture.up();
    });

    testWidgets('overshoots on release, then settles at full size', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject());

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(buttonKey)),
      );
      await tester.pumpAndSettle();
      await gesture.up();

      var peak = 0.0;
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        peak = currentScale(tester) > peak ? currentScale(tester) : peak;
      }
      await tester.pumpAndSettle();

      expect(peak, greaterThan(1.0));
      expect(currentScale(tester), 1.0);
    });

    testWidgets('a quick tap still shrinks before popping back', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject());

      await tester.tap(find.byKey(buttonKey));
      // First frame only starts the ticker.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 90));

      expect(currentScale(tester), closeTo(0.9, 0.001));
      await tester.pumpAndSettle();
      expect(currentScale(tester), 1.0);
    });

    testWidgets('keeps the child tappable', (tester) async {
      var taps = 0;
      await tester.pumpWidget(buildSubject(onTap: () => taps++));

      await tester.tap(find.byKey(buttonKey));
      await tester.pumpAndSettle();

      expect(taps, 1);
    });

    testWidgets('does not animate when animations are disabled', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject(disableAnimations: true));

      expect(
        find.descendant(
          of: find.byType(PressScale),
          matching: find.byType(ScaleTransition),
        ),
        findsNothing,
      );
    });
  });
}
