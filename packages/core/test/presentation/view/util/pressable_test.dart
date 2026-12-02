import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

void main() {
  const childKey = Key('child');

  late MockServices services;
  late MockHapticsService haptics;

  setUp(() {
    services = MockServices();
    haptics = MockHapticsService();
    when(() => services.hapticsService).thenReturn(haptics);
  });

  Widget buildSubject({
    VoidCallback? onTap,
    PressHaptic haptic = PressHaptic.tap,
    bool scale = true,
  }) {
    return Provider<Services>.value(
      value: services,
      child: MaterialApp(
        home: ListView(
          children: [
            Center(
              child: Pressable(
                onTap: onTap,
                haptic: haptic,
                scale: scale,
                semanticLabel: 'Press me',
                child: const ColoredBox(
                  key: childKey,
                  color: Colors.black,
                  child: SizedBox.square(dimension: 48),
                ),
              ),
            ),
            const SizedBox(height: 2000),
          ],
        ),
      ),
    );
  }

  Finder pressScale() => find.descendant(
    of: find.byType(Pressable),
    matching: find.byType(PressScale),
  );

  group('Pressable tap target', () {
    const small = Key('small');

    Widget buildSized({
      required Widget child,
      double minTapTarget = kMinInteractiveDimension,
      VoidCallback? onTap,
    }) {
      return Provider<Services>.value(
        value: services,
        child: MaterialApp(
          home: Center(
            child: Pressable(
              onTap: onTap ?? () {},
              minTapTarget: minTapTarget,
              child: child,
            ),
          ),
        ),
      );
    }

    const smallChild = SizedBox(key: small, width: 20, height: 30);

    testWidgets('grows a small child to 48x48, centered', (tester) async {
      await tester.pumpWidget(buildSized(child: smallChild));

      expect(tester.getSize(find.byType(Pressable)), const Size(48, 48));
      expect(tester.getSize(find.byKey(small)), const Size(20, 30));
      expect(
        tester.getCenter(find.byKey(small)),
        tester.getCenter(find.byType(Pressable)),
      );
    });

    testWidgets('taps in the padding count', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        buildSized(child: smallChild, onTap: () => taps++),
      );

      final topLeft = tester.getTopLeft(find.byType(Pressable));
      await tester.tapAt(topLeft + const Offset(2, 2));
      await tester.pumpAndSettle();

      expect(taps, 1);
      verify(() => haptics.tap()).called(1);
    });

    testWidgets('leaves a large child at its own size', (tester) async {
      await tester.pumpWidget(
        buildSized(child: const SizedBox(width: 120, height: 60)),
      );

      expect(tester.getSize(find.byType(Pressable)), const Size(120, 60));
    });

    testWidgets('passes tight constraints through to the child', (
      tester,
    ) async {
      await tester.pumpWidget(
        Provider<Services>.value(
          value: services,
          child: MaterialApp(
            home: Center(
              child: SizedBox(
                width: 200,
                height: 40,
                child: Pressable(
                  onTap: () {},
                  child: const SizedBox.shrink(key: small),
                ),
              ),
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byKey(small)), const Size(200, 40));
    });

    testWidgets('minTapTarget 0 sizes to the child', (tester) async {
      await tester.pumpWidget(buildSized(child: smallChild, minTapTarget: 0));

      expect(tester.getSize(find.byType(Pressable)), const Size(20, 30));
    });
  });

  group('Pressable', () {
    testWidgets('plays a tap haptic, then calls onTap', (tester) async {
      final calls = <String>[];
      when(() => haptics.tap()).thenAnswer((_) => calls.add('haptic'));
      await tester.pumpWidget(buildSubject(onTap: () => calls.add('onTap')));

      await tester.tap(find.byKey(childKey));
      await tester.pumpAndSettle();

      expect(calls, ['haptic', 'onTap']);
    });

    testWidgets('plays a selection haptic when asked', (tester) async {
      await tester.pumpWidget(
        buildSubject(onTap: () {}, haptic: PressHaptic.select),
      );

      await tester.tap(find.byKey(childKey));
      await tester.pumpAndSettle();

      verify(() => haptics.select()).called(1);
      verifyNever(() => haptics.tap());
    });

    testWidgets('plays no haptic with PressHaptic.none', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        buildSubject(onTap: () => taps++, haptic: PressHaptic.none),
      );

      await tester.tap(find.byKey(childKey));
      await tester.pumpAndSettle();

      expect(taps, 1);
      verifyZeroInteractions(haptics);
    });

    testWidgets('stays silent when the press turns into a scroll', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(buildSubject(onTap: () => taps++));

      await tester.drag(find.byKey(childKey), const Offset(0, -200));
      await tester.pumpAndSettle();

      expect(taps, 0);
      verifyZeroInteractions(haptics);
    });

    testWidgets('is disabled without onTap', (tester) async {
      await tester.pumpWidget(buildSubject());

      await tester.tap(find.byKey(childKey), warnIfMissed: false);
      await tester.pumpAndSettle();

      verifyZeroInteractions(haptics);
      expect(pressScale(), findsNothing);
      expect(
        tester.getSemantics(find.byType(Pressable)),
        isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
      );
    });

    testWidgets('scales by default and can opt out', (tester) async {
      await tester.pumpWidget(buildSubject(onTap: () {}));
      expect(pressScale(), findsOneWidget);

      await tester.pumpWidget(buildSubject(onTap: () {}, scale: false));
      expect(pressScale(), findsNothing);
    });

    testWidgets('exposes an enabled button with its label', (tester) async {
      await tester.pumpWidget(buildSubject(onTap: () {}));

      expect(
        tester.getSemantics(find.byType(Pressable)),
        isSemantics(
          label: 'Press me',
          isButton: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
    });
  });
}
