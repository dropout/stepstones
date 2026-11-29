import 'dart:async';

import 'package:core/src/util/result.dart';

extension ResultStream<T> on Stream<T> {
  /// Emits values as [Ok] and caught [Exception]s, mapped by [mapError], as [Err].
  ///
  /// [Error]s stay stream errors because they signal bugs. This does not keep a source alive
  /// that closes after an error, such as a Firestore snapshot stream.
  Stream<Result<T, E>> asResults<E>(E Function(Exception error) mapError) {
    return transform(
      StreamTransformer.fromHandlers(
        handleData: (value, sink) => sink.add(Ok(value)),
        handleError: (error, stackTrace, sink) {
          if (error is Exception) {
            sink.add(Err(mapError(error), stackTrace));
          } else {
            sink.addError(error, stackTrace);
          }
        },
      ),
    );
  }
}
