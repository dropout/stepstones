import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:core/core.dart';
import 'package:timer/src/domain/entity/timer_session_entity.dart';
import 'package:timer/src/data/mapper/timer_settings_mapper.dart';
import 'package:timer/src/domain/entity/playback_state_entity.dart';
import 'package:timer/src/domain/entity/timer_state_entity.dart';
import 'package:timer/src/domain/enum/playback_status.dart';
import 'package:timer/src/domain/enum/timer_stage.dart';
import 'package:timer/src/domain/enum/timer_status.dart';
import 'package:timer/src/presentation/viewmodel/timer_cubit.dart';
import 'package:timer/src/public/model/timer_settings.dart';

import '../../timer_mock_definitions.dart';

void main() async {
  group('TimerAudioServiceElapsedTimeSource', () {
    late MockTimerAudioService mockAudioService;
    late TimerAudioServiceElapsedTimeSource elapsedTimeSource;

    setUp(() {
      mockAudioService = MockTimerAudioService();
      elapsedTimeSource = TimerAudioServiceElapsedTimeSource(mockAudioService);
    });

    test('emits elapsed time based on audio service playback state', () async {
      final StreamController<PlaybackStateEntity> playbackStateStreamController =
          StreamController<PlaybackStateEntity>();

      when(() => mockAudioService.playbackStateStream).thenAnswer((_) => playbackStateStreamController.stream);

      final List<Duration> emittedDurations = [];
      final subscription = elapsedTimeSource.elapsedTimeStream.listen(
        emittedDurations.add,
      );

      // Emit a playback state with position 5 seconds
      playbackStateStreamController.add(
        PlaybackStateEntity(
          status: PlaybackStatus.playing,
          position: Duration(seconds: 5),
        ),
      );

      // Emit another playback state with position 10 seconds
      playbackStateStreamController.add(
        PlaybackStateEntity(
          status: PlaybackStatus.playing,
          position: Duration(seconds: 10),
        ),
      );

      await Future.delayed(Duration.zero); // Allow stream to process

      expect(emittedDurations, [Duration(seconds: 5), Duration(seconds: 10)]);

      await subscription.cancel();
      await playbackStateStreamController.close();
    });
  });

  group('TimerCubit', () {
    final DateTime fixedTime = clock.now();

    late TimerSettings defaultTimerSettings;
    late MockTimerAudioService mockAudioService;
    late MockConfigureEventSchedulerUseCase mockConfigureEventSchedulerUseCase;
    late MockStartTimerUseCase mockStartTimerUseCase;
    late MockPlaybackStateChangeUseCase mockPlaybackStateChangeUseCase;
    late MockCompleteTimerUseCase mockCompleteTimerUseCase;
    late TimerEventScheduler eventScheduler;
    late CrashlyticsService loggingCrashlyticsService;
    late MockSessionNavigator sessionNavigator;

    late StreamController<PlaybackStateEntity> playbackStateStreamController;

    TimerCubit createTimerCubit({TimerSettings? timerSettings}) => TimerCubit(
      timerSettings: timerSettings ?? defaultTimerSettings,
      audioService: mockAudioService,
      eventScheduler: eventScheduler,
      crashlyticsService: loggingCrashlyticsService,
      configureEventSchedulerUseCase: mockConfigureEventSchedulerUseCase,
      startTimerUseCase: mockStartTimerUseCase,
      playbackStateChangeUseCase: mockPlaybackStateChangeUseCase,
      completeTimerUseCase: mockCompleteTimerUseCase,
      sessionNavigator: sessionNavigator,
    );

    setUpAll(() {
      defaultTimerSettings = TimerSettings();
      registerFallbackValue(TimerSettings());
      registerFallbackValue(Duration.zero);
      registerFallbackValue(DateTime(2026));
      registerFallbackValue(SessionType.timer);
      registerFallbackValue(NavigationType.go);
      playbackStateStreamController = StreamController<PlaybackStateEntity>.broadcast();

      registerFallbackValue(
        TimerStateEntity(
          timerSettings: defaultTimerSettings.toDomain(),
          timerStatus: TimerStatus.idle,
          timerStage: TimerStage.warmup,
          elapsedWarmupTime: Duration.zero,
          elapsedTime: Duration.zero,
        ),
      );

      registerFallbackValue(
        PlaybackStateEntity(
          status: PlaybackStatus.idle,
          position: Duration.zero,
        ),
      );
    });

    setUp(() {
      mockAudioService = MockTimerAudioService();
      loggingCrashlyticsService = LoggingCrashlyticsService();
      eventScheduler = TimerEventScheduler(
        source: TimerAudioServiceElapsedTimeSource(mockAudioService),
      );

      sessionNavigator = MockSessionNavigator();
      mockConfigureEventSchedulerUseCase = MockConfigureEventSchedulerUseCase();
      mockStartTimerUseCase = MockStartTimerUseCase();
      mockPlaybackStateChangeUseCase = MockPlaybackStateChangeUseCase();
      mockCompleteTimerUseCase = MockCompleteTimerUseCase();

      when(() => mockAudioService.playbackStateStream).thenAnswer((_) => playbackStateStreamController.stream);

      when(() => mockAudioService.stop()).thenAnswer((_) => Future.value(null));
      when(() => mockAudioService.stopSound()).thenAnswer((_) => Future.value(null));
    });

    tearDownAll(() {
      playbackStateStreamController.close();
    });

    test('can be created with its default values', () async {
      final timerCubit = createTimerCubit();

      expect(timerCubit.state, isA<TimerStateEntity>());
      expect(timerCubit.state.timerSettings, defaultTimerSettings.toDomain());
      expect(timerCubit.state.timerStatus, TimerStatus.idle);
      expect(timerCubit.state.elapsedTime, Duration.zero);

      verify(
        () => mockConfigureEventSchedulerUseCase.execute(
          timerSettings: defaultTimerSettings.toDomain(),
          onWarmupCompleted: any(named: 'onWarmupCompleted'),
          onInterval: any(named: 'onInterval'),
          onTimerCompleted: any(named: 'onTimerCompleted'),
        ),
      ).called(1);

      // close the cubit to clean up resources
      await timerCubit.close();
    });

    test('navigates with the id and times of the session it completed', () async {
      void Function(Duration)? onCompleted;
      when(
        () => mockConfigureEventSchedulerUseCase.execute(
          timerSettings: defaultTimerSettings.toDomain(),
          onWarmupCompleted: any(named: 'onWarmupCompleted'),
          onInterval: any(named: 'onInterval'),
          onTimerCompleted: any(named: 'onTimerCompleted'),
        ),
      ).thenAnswer((i) {
        onCompleted = i.namedArguments[#onTimerCompleted] as void Function(Duration);
      });
      final start = DateTime(2026, 3, 1, 8);
      final end = DateTime(2026, 3, 1, 8, 10);
      final session = TimerSessionEntity(
        id: 'session-1',
        type: TimerSessionEntityType.sitting,
        startTime: start,
        endTime: end,
        duration: const Duration(minutes: 10),
      );
      when(() => mockCompleteTimerUseCase.execute(any(), any())).thenAnswer(
        (_) async => (
          session: session,
          publishError: null,
          publishStackTrace: null,
          timerState: TimerStateEntity.initial(
            timerSettings: defaultTimerSettings.toDomain(),
          ).copyWith(timerStatus: TimerStatus.completed),
        ),
      );
      when(
        () => sessionNavigator.navigateToSessionCompletedScreen(
          sessionId: any(named: 'sessionId'),
          startTime: any(named: 'startTime'),
          endTime: any(named: 'endTime'),
          duration: any(named: 'duration'),
          sessionType: any(named: 'sessionType'),
          navigationType: any(named: 'navigationType'),
        ),
      ).thenAnswer((_) async {});

      final timerCubit = createTimerCubit();
      onCompleted!(const Duration(minutes: 10));
      await Future<void>.delayed(Duration.zero);

      verify(
        () => sessionNavigator.navigateToSessionCompletedScreen(
          sessionId: 'session-1',
          startTime: start,
          endTime: end,
          duration: const Duration(minutes: 10),
          sessionType: SessionType.timer,
          navigationType: NavigationType.go,
        ),
      ).called(1);
      await timerCubit.close();
    });

    test('still navigates and records the error when publishing failed', () async {
      void Function(Duration)? onCompleted;
      when(
        () => mockConfigureEventSchedulerUseCase.execute(
          timerSettings: defaultTimerSettings.toDomain(),
          onWarmupCompleted: any(named: 'onWarmupCompleted'),
          onInterval: any(named: 'onInterval'),
          onTimerCompleted: any(named: 'onTimerCompleted'),
        ),
      ).thenAnswer((i) {
        onCompleted = i.namedArguments[#onTimerCompleted] as void Function(Duration);
      });
      final start = DateTime(2026, 3, 1, 8);
      final end = DateTime(2026, 3, 1, 8, 10);
      final session = TimerSessionEntity(
        id: 'session-1',
        type: TimerSessionEntityType.sitting,
        startTime: start,
        endTime: end,
        duration: const Duration(minutes: 10),
      );
      when(() => mockCompleteTimerUseCase.execute(any(), any())).thenAnswer(
        (_) async => (
          session: session,
          publishError: StateError('boom'),
          publishStackTrace: StackTrace.empty,
          timerState: TimerStateEntity.initial(
            timerSettings: defaultTimerSettings.toDomain(),
          ).copyWith(timerStatus: TimerStatus.completed),
        ),
      );
      when(
        () => sessionNavigator.navigateToSessionCompletedScreen(
          sessionId: any(named: 'sessionId'),
          startTime: any(named: 'startTime'),
          endTime: any(named: 'endTime'),
          duration: any(named: 'duration'),
          sessionType: any(named: 'sessionType'),
          navigationType: any(named: 'navigationType'),
        ),
      ).thenAnswer((_) async {});

      final recordingCrashlytics = MockCrashlyticsService();
      loggingCrashlyticsService = recordingCrashlytics;
      final timerCubit = createTimerCubit();
      onCompleted!(const Duration(minutes: 10));
      await Future<void>.delayed(Duration.zero);

      verify(
        () => sessionNavigator.navigateToSessionCompletedScreen(
          sessionId: 'session-1',
          startTime: start,
          endTime: end,
          duration: const Duration(minutes: 10),
          sessionType: SessionType.timer,
          navigationType: NavigationType.go,
        ),
      ).called(1);
      verify(
        () => recordingCrashlytics.recordError(
          exception: any(named: 'exception'),
          stackTrace: any(named: 'stackTrace'),
          reason: any(named: 'reason'),
        ),
      ).called(1);
      await timerCubit.close();
    });

    test('can close resources', () async {
      final timerCubit = createTimerCubit();

      await timerCubit.close();

      expect(playbackStateStreamController.hasListener, false);

      expect(eventScheduler.hasListeners, false);
      expect(eventScheduler.isRunning, false);
      expect(eventScheduler.listenerCount, 0);

      verify(() => mockAudioService.stop()).called(1);
    });

    test('closing before completion stops the playing cue', () async {
      final timerCubit = createTimerCubit();

      await timerCubit.close();

      verify(() => mockAudioService.stopSound()).called(1);
    });

    test('closing after completion lets the ending cue play out', () async {
      final timerCubit = createTimerCubit();
      timerCubit.finish();

      await timerCubit.close();

      verifyNever(() => mockAudioService.stopSound());
    });

    blocTest<TimerCubit, TimerStateEntity>(
      'can start a timer session',
      build: () {
        final timerCubit = createTimerCubit();

        when(() => mockStartTimerUseCase.execute(timerCubit.state)).thenAnswer(
          (_) async => TimerStateEntity(
            timerSettings: defaultTimerSettings.toDomain(),
            timerStatus: TimerStatus.running,
            timerStage: TimerStage.warmup,
            elapsedWarmupTime: Duration.zero,
            elapsedTime: Duration.zero,
            startTime: fixedTime,
          ),
        );

        return timerCubit;
      },
      act: (cubit) async {
        await withClock(Clock.fixed(fixedTime), () async {
          await cubit.start();
        });
      },
      expect: () => [
        TimerStateEntity(
          timerSettings: defaultTimerSettings.toDomain(),
          timerStatus: TimerStatus.running,
          timerStage: TimerStage.warmup,
          elapsedWarmupTime: Duration.zero,
          elapsedTime: Duration.zero,
          startTime: fixedTime,
        ),
      ],
      verify: (cubit) {
        verify(
          () => mockStartTimerUseCase.execute(
            TimerStateEntity(
              timerSettings: defaultTimerSettings.toDomain(),
              timerStatus: TimerStatus.idle,
              timerStage: TimerStage.warmup,
              elapsedWarmupTime: Duration.zero,
              elapsedTime: Duration.zero,
            ),
          ),
        ).called(1);
      },
    );

    blocTest<TimerCubit, TimerStateEntity>(
      'can pause',
      build: () {
        when(() => mockAudioService.pause()).thenAnswer((_) => Future.value(null));
        final timerCubit = createTimerCubit();
        return timerCubit;
      },
      act: (cubit) async {
        cubit.pause();
      },
      expect: () => [],
      verify: (timerCubit) {
        verifyInOrder([() => mockAudioService.pause()]);
      },
    );

    blocTest<TimerCubit, TimerStateEntity>(
      'can resume',
      build: () {
        when(() => mockAudioService.resume()).thenAnswer((_) => Future.value(null));
        final timerCubit = createTimerCubit();
        return timerCubit;
      },
      act: (cubit) async {
        cubit.resume();
      },
      expect: () => [],
      verify: (timerCubit) {
        verifyInOrder([() => mockAudioService.resume()]);
      },
    );

    blocTest<TimerCubit, TimerStateEntity>(
      'can finish timer',
      build: () {
        when(() => mockAudioService.stop()).thenAnswer((_) => Future.value(null));

        final timerCubit = createTimerCubit();
        return timerCubit;
      },
      act: (cubit) async {
        withClock(Clock.fixed(fixedTime), () {
          cubit.finish();
        });
      },
      expect: () => [
        TimerStateEntity(
          timerSettings: defaultTimerSettings.toDomain(),
          timerStatus: TimerStatus.completed,
          timerStage: TimerStage.warmup,
          elapsedWarmupTime: Duration.zero,
          elapsedTime: Duration.zero,
          endTime: fixedTime,
        ),
      ],
      verify: (timerCubit) {
        verifyInOrder([() => mockAudioService.stop()]);
        verifyInOrder([() => eventScheduler.stop()]);
      },
    );

    blocTest<TimerCubit, TimerStateEntity>(
      'can handle playbackstate change when not yet started',
      build: () {
        final timerCubit = createTimerCubit();
        return timerCubit;
      },
      act: (cubit) async {
        playbackStateStreamController.add(
          PlaybackStateEntity(
            status: PlaybackStatus.playing,
            position: Duration.zero,
          ),
        );
        await Future.delayed(Duration.zero); // allow stream to process
      },
      expect: () => [],
      verify: (timerCubit) {
        verifyNever(() => mockPlaybackStateChangeUseCase.execute(any(), any()));
      },
    );

    blocTest<TimerCubit, TimerStateEntity>(
      'can handle playbackstate change when already started',
      build: () {
        final timerCubit = createTimerCubit();
        return timerCubit;
      },
      act: (cubit) async {
        playbackStateStreamController.add(
          PlaybackStateEntity(
            status: PlaybackStatus.playing,
            position: Duration.zero,
          ),
        );
        await Future.delayed(Duration.zero); // allow stream to process
      },
      expect: () => [],
      verify: (timerCubit) {
        verifyNever(() => mockPlaybackStateChangeUseCase.execute(any(), any()));
      },
    );

    blocTest<TimerCubit, TimerStateEntity>(
      'can handle playbackstate change when completed',
      build: () {
        return createTimerCubit();
      },
      act: (cubit) async {
        await withClock(Clock.fixed(fixedTime), () async {
          cubit.finish();

          playbackStateStreamController.add(
            PlaybackStateEntity(
              status: PlaybackStatus.playing,
              position: Duration.zero,
            ),
          );
          await Future.delayed(Duration.zero); // allow stream to process
        });
      },
      expect: () => [
        TimerStateEntity(
          timerSettings: defaultTimerSettings.toDomain(),
          timerStatus: TimerStatus.completed,
          timerStage: TimerStage.warmup,
          elapsedWarmupTime: Duration.zero,
          elapsedTime: Duration.zero,
          endTime: fixedTime,
        ),
      ],
      verify: (timerCubit) {
        verifyNever(() => mockPlaybackStateChangeUseCase.execute(any(), any()));
      },
    );
  });
  // eof group
} // eof main
