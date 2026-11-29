/// The outcome of an operation whose failures callers are expected to handle.
///
/// Return it from module public APIs and consume it with an exhaustive `switch`.
/// Only expected failures belong in [Err]; programming errors should still throw.
sealed class Result<T, E> {
  const Result();

  /// Runs [action] and returns its value as [Ok], or a caught [Exception] mapped by [mapError] as [Err].
  ///
  /// [Error]s are rethrown because they signal bugs, not expected failures.
  static Future<Result<T, E>> guard<T, E>(
    Future<T> Function() action, {
    required E Function(Exception error) mapError,
  }) async {
    try {
      return Ok(await action());
    } on Exception catch (error, stackTrace) {
      return Err(mapError(error), stackTrace);
    }
  }

  Result<U, E> map<U>(U Function(T value) transform) => switch (this) {
    Ok(:final value) => Ok(transform(value)),
    Err(:final error, :final stackTrace) => Err(error, stackTrace),
  };

  Result<T, F> mapError<F>(F Function(E error) transform) => switch (this) {
    Ok(:final value) => Ok(value),
    Err(:final error, :final stackTrace) => Err(transform(error), stackTrace),
  };
}

final class Ok<T, E> extends Result<T, E> {
  const Ok(this.value);

  final T value;

  @override
  bool operator ==(Object other) => other is Ok<T, E> && other.value == value;

  @override
  int get hashCode => Object.hash(Ok, value);

  @override
  String toString() => 'Ok($value)';
}

final class Err<T, E> extends Result<T, E> {
  const Err(this.error, [this.stackTrace]);

  final E error;

  /// Kept because nothing is thrown, so crash reports still need the original failure site.
  final StackTrace? stackTrace;

  /// Ignores [stackTrace] so tests can compare failures by value.
  @override
  bool operator ==(Object other) => other is Err<T, E> && other.error == error;

  @override
  int get hashCode => Object.hash(Err, error);

  @override
  String toString() => 'Err($error)';
}
