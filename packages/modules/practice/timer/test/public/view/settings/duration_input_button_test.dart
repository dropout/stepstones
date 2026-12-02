import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:timer/src/public/view/timer_settings/input_button.dart';

void main() {
  group('DurationInputButton', () {
    late MockServices services;
    late MockHapticsService haptics;

    setUp(() {
      services = MockServices();
      haptics = MockHapticsService();
      when(() => services.hapticsService).thenReturn(haptics);
    });

    Widget buildSubject({required Widget child, VoidCallback? onTap}) {
      return Provider<Services>.value(
        value: services,
        child: MaterialApp(
          home: Scaffold(
            body: InputButton(onTap: onTap ?? () {}, child: child),
          ),
        ),
      );
    }

    testWidgets('renders child into a pressable', (tester) async {
      const testKey = Key('test-child');
      await tester.pumpWidget(buildSubject(child: Container(key: testKey)));

      expect(find.byType(Pressable), findsOneWidget);
      expect(find.byKey(testKey), findsOneWidget);
    });

    testWidgets('calls onTap with a tap haptic when tapped', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        buildSubject(
          onTap: () => tapped = true,
          child: const Text('Tap me'),
        ),
      );

      await tester.tap(find.text('Tap me'));
      await tester.pumpAndSettle();

      expect(tapped, isTrue);
      verify(() => haptics.tap()).called(1);
    });
  });
}
