import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:core/core.dart';
import 'package:profile/profile.dart';

part 'session_completed_cubit.freezed.dart';

@freezed
sealed class SessionCompletedState with _$SessionCompletedState {
  const factory SessionCompletedState.waiting() = SessionCompletedWaitingState;

  const factory SessionCompletedState.progress({
    required SessionStatsChange change,
  }) = SessionCompletedProgressState;

  const factory SessionCompletedState.unavailable() = SessionCompletedUnavailableState;
}

/// Presents the stats change that profile recorded for a session; it triggers no writes.
class SessionCompletedCubit extends Cubit<SessionCompletedState> with LoggerMixin {
  final ProfilePublicApi profilePublicApi;
  final CrashlyticsService crashlyticsService;
  final Duration timeout;

  StreamSubscription<SessionStatsChange?>? _subscription;
  Timer? _timer;

  SessionCompletedCubit({
    required this.profilePublicApi,
    required this.crashlyticsService,
    this.timeout = const Duration(seconds: 20),
  }) : super(const SessionCompletedState.waiting());

  /// Watches the progress of a session for the given profile and session IDs.
  /// Emits [SessionCompletedState.progress] when a stats change is recorded.
  /// Emits [SessionCompletedState.unavailable] if no stats change is recorded within the timeout.
  Future<void> watchProgress(String profileId, String sessionId) async {
    // Cancel any existing subscriptions and timers before starting a new watch.
    await _cancel();

    // Start a timer that will emit unavailable state if
    // no stats change is recorded within the timeout.
    _timer = Timer(timeout, () {
      _cancel();
      if (isClosed) return;
      crashlyticsService.recordError(
        exception: TimeoutException(
          'No stats change recorded for session $sessionId',
          timeout,
        ),
        stackTrace: StackTrace.current,
        reason: 'Session stats change did not arrive in time',
      );
      emit(const SessionCompletedState.unavailable());
    });

    // Listen for session stats changes from the profile public API.
    // Emit progress state when a stats change is received.
    _subscription = profilePublicApi
        .watchSessionStatsChange(profileId, sessionId)
        .listen(
          (change) {
            if (change == null || isClosed) return;
            _cancel();
            emit(SessionCompletedState.progress(change: change));
          },
          onError: (Object e, StackTrace stack) {
            _cancel();
            crashlyticsService.recordError(
              exception: e,
              stackTrace: stack,
              reason: 'Error watching session stats change',
            );
            if (!isClosed) emit(const SessionCompletedState.unavailable());
          },
        );
  }

  /// Stops watching without emitting or recording an error, for profiles with statistics turned off.
  Future<void> cancel() => _cancel();

  /// Cancels any active session stats change subscriptions and timers.
  Future<void> _cancel() async {
    _timer?.cancel();
    _timer = null;
    final subscription = _subscription;
    _subscription = null;
    await subscription?.cancel();
  }

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
