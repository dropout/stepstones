import 'dart:async';

import 'package:core/src/util/result.dart';
import 'package:core/src/util/result_stream.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('emits values as Ok and Exceptions as Err without closing the stream', () {
    final controller = StreamController<int>();

    expect(
      controller.stream.asResults((error) => error.toString()),
      emitsInOrder([
        const Ok<int, String>(1),
        const Err<int, String>('Exception: offline'),
        const Ok<int, String>(2),
        emitsDone,
      ]),
    );

    controller
      ..add(1)
      ..addError(Exception('offline'))
      ..add(2)
      ..close();
  });

  test('keeps the stack trace of a mapped error', () async {
    final trace = StackTrace.current;
    final result = await Stream<int>.error(Exception('offline'), trace).asResults((e) => e.toString()).first;

    expect((result as Err<int, String>).stackTrace, same(trace));
  });

  test('passes Errors through as stream errors', () {
    expect(Stream<int>.error(StateError('bug')).asResults((e) => e.toString()), emitsError(isStateError));
  });
}
