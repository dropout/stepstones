import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:session/src/presentation/viewmodel/session_completed/session_completed_cubit.dart';

import '../../session_mock_definitions.dart';

void main() {
  late MockProfilePublicApi profileApi;
  late MockCrashlyticsService crashlytics;
  late StreamController<SessionStatsChange?> controller;

  final change = SessionStatsChange(
    sessionId: 's1',
    before: const ProfileStatsReport(),
    after: const ProfileStatsReport(),
    appliedAt: DateTime(2026),
  );

  SessionCompletedCubit build({Duration timeout = const Duration(seconds: 20)}) => SessionCompletedCubit(
    profilePublicApi: profileApi,
    crashlyticsService: crashlytics,
    timeout: timeout,
  );

  void verifyRecorded(int times) => verify(
    () => crashlytics.recordError(
      exception: any(named: 'exception'),
      stackTrace: any(named: 'stackTrace'),
      reason: any(named: 'reason'),
    ),
  ).called(times);

  setUp(() {
    profileApi = MockProfilePublicApi();
    crashlytics = MockCrashlyticsService();
    controller = StreamController<SessionStatsChange?>();
    when(() => profileApi.watchSessionStatsChange('p1', 's1')).thenAnswer((_) => controller.stream);
  });

  tearDown(() {
    unawaited(controller.close());
  });

  test('starts in waiting', () {
    expect(build().state, const SessionCompletedState.waiting());
  });

  blocTest<SessionCompletedCubit, SessionCompletedState>(
    'waiting -> progress on the first record',
    build: build,
    act: (cubit) async {
      await cubit.watchProgress('p1', 's1');
      controller.add(change);
    },
    expect: () => [SessionCompletedState.progress(change: change)],
  );

  blocTest<SessionCompletedCubit, SessionCompletedState>(
    'ignores null emissions until a record arrives',
    build: build,
    act: (cubit) async {
      await cubit.watchProgress('p1', 's1');
      controller.add(null);
      await Future<void>.delayed(Duration.zero);
      controller.add(change);
    },
    expect: () => [SessionCompletedState.progress(change: change)],
  );

  blocTest<SessionCompletedCubit, SessionCompletedState>(
    'timeout -> unavailable and records an error',
    build: () => build(timeout: const Duration(milliseconds: 20)),
    act: (cubit) => cubit.watchProgress('p1', 's1'),
    wait: const Duration(milliseconds: 60),
    expect: () => [const SessionCompletedState.unavailable()],
    verify: (_) => verifyRecorded(1),
  );

  blocTest<SessionCompletedCubit, SessionCompletedState>(
    'stream error -> unavailable and records an error',
    build: build,
    act: (cubit) async {
      await cubit.watchProgress('p1', 's1');
      controller.addError(StateError('boom'));
    },
    expect: () => [const SessionCompletedState.unavailable()],
    verify: (_) => verifyRecorded(1),
  );

  blocTest<SessionCompletedCubit, SessionCompletedState>(
    'a record arriving after progress is ignored and the timer is cancelled',
    build: () => build(timeout: const Duration(milliseconds: 20)),
    act: (cubit) async {
      await cubit.watchProgress('p1', 's1');
      controller.add(change);
    },
    wait: const Duration(milliseconds: 60),
    expect: () => [SessionCompletedState.progress(change: change)],
    verify: (_) => verifyNever(
      () => crashlytics.recordError(
        exception: any(named: 'exception'),
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ),
  );

  test('close cancels the subscription and the timeout', () async {
    final cubit = build(timeout: const Duration(milliseconds: 20));
    await cubit.watchProgress('p1', 's1');
    expect(controller.hasListener, isTrue);

    await cubit.close();
    expect(controller.hasListener, isFalse);

    await Future<void>.delayed(const Duration(milliseconds: 60));
    verifyNever(
      () => crashlytics.recordError(
        exception: any(named: 'exception'),
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    );
  });

  blocTest<SessionCompletedCubit, SessionCompletedState>(
    'cancel stops watching without emitting or recording an error',
    build: () => build(timeout: const Duration(milliseconds: 10)),
    act: (cubit) async {
      await cubit.watchProgress('p1', 's1');
      await cubit.cancel();
      controller.add(change);
      await Future<void>.delayed(const Duration(milliseconds: 30));
    },
    expect: () => <SessionCompletedState>[],
    verify: (_) => verifyNever(
      () => crashlytics.recordError(
        exception: any(named: 'exception'),
        stackTrace: any(named: 'stackTrace'),
        reason: any(named: 'reason'),
      ),
    ),
  );
}
