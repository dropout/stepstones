import 'package:core/src/util/result.dart';
import 'package:flutter_test/flutter_test.dart';

enum _Failure { network, other }

String _describe(Result<int, _Failure> result) => switch (result) {
  Ok(:final value) => 'ok $value',
  Err(error: .network) => 'offline',
  Err(error: .other) => 'other',
};

void main() {
  group('Result.guard', () {
    test('wraps a returned value in Ok', () async {
      final result = await Result.guard(() async => 42, mapError: (_) => _Failure.other);

      expect(result, const Ok<int, _Failure>(42));
    });

    test('maps a thrown Exception to Err and keeps the stack trace', () async {
      final result = await Result.guard<int, _Failure>(
        () async => throw const FormatException('bad'),
        mapError: (error) => error is FormatException ? _Failure.network : _Failure.other,
      );

      expect(result, const Err<int, _Failure>(_Failure.network));
      expect((result as Err<int, _Failure>).stackTrace, isNotNull);
    });

    test('rethrows Errors because they are bugs', () {
      expect(
        () => Result.guard<int, _Failure>(() async => throw StateError('bug'), mapError: (_) => _Failure.other),
        throwsStateError,
      );
    });
  });

  group('map', () {
    test('transforms an Ok value', () {
      expect(const Ok<int, _Failure>(2).map((v) => v * 2), const Ok<int, _Failure>(4));
    });

    test('keeps an Err and its stack trace', () {
      final trace = StackTrace.current;
      final mapped = Err<int, _Failure>(_Failure.network, trace).map((v) => v * 2);

      expect(mapped, const Err<int, _Failure>(_Failure.network));
      expect((mapped as Err<int, _Failure>).stackTrace, same(trace));
    });
  });

  group('mapError', () {
    test('transforms an Err error and keeps the stack trace', () {
      final trace = StackTrace.current;
      final mapped = Err<int, _Failure>(_Failure.network, trace).mapError((e) => e.name);

      expect(mapped, const Err<int, String>('network'));
      expect((mapped as Err<int, String>).stackTrace, same(trace));
    });

    test('keeps an Ok value', () {
      expect(const Ok<int, _Failure>(1).mapError((e) => e.name), const Ok<int, String>(1));
    });
  });

  test('supports exhaustive switches over Ok and every failure', () {
    expect(_describe(const Ok(3)), 'ok 3');
    expect(_describe(const Err(.network)), 'offline');
    expect(_describe(const Err(.other)), 'other');
  });
}
