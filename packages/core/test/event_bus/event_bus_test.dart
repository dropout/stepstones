import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';

class _EventA implements AppEvent {
  @override
  final DateTime timestamp = DateTime(2024);
}

class _EventB implements AppEvent {
  @override
  final DateTime timestamp = DateTime(2024);
}

void main() {
  late DefaultAppEventBus bus;

  setUp(() => bus = DefaultAppEventBus());

  test('delivers events by type to listeners', () async {
    final received = <_EventA>[];
    final sub = bus.on<_EventA>().listen(received.add);
    final event = _EventA();

    bus.publish(event);
    await Future<void>.delayed(Duration.zero);

    expect(received, [event]);
    await sub.cancel();
  });

  test('ignores events of other types', () async {
    final received = <_EventA>[];
    final sub = bus.on<_EventA>().listen(received.add);

    bus.publish(_EventB());
    await Future<void>.delayed(Duration.zero);

    expect(received, isEmpty);
    await sub.cancel();
  });

  test('publishing without listeners does not throw', () {
    expect(() => bus.publish(_EventA()), returnsNormally);
  });
}
