import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:core/core.dart';
import 'package:timer/src/domain/entity/timer_settings_entity.dart';
import 'package:timer/src/domain/entity/timer_settings_history_record_entity.dart';
import 'package:timer/src/presentation/viewmodel/timer_settings_history/timer_settings_history_cubit.dart';
import 'package:timer/src/public/model/timer_settings.dart';
import 'package:timer/src/public/viewmodel/timer_settings_cubit.dart';

import '../../timer_mock_definitions.dart';

void main() {
  late MockTimerSettingsHistoryRepository repository;
  late MockTimerSettingsCubit timerSettingsCubit;

  TimerSettingsHistoryRecordEntity record(int minutes) => TimerSettingsHistoryRecordEntity(
    id: '$minutes',
    timerSettings: TimerSettingsEntity(duration: Duration(minutes: minutes)),
    useCount: 1,
    lastUsed: DateTime(2026, 12, 1),
  );

  List<int> durations(TimerSettingsHistoryState state) =>
      (state as TimerSettingsHistoryLoaded).timerSettingsList.map((e) => e.timerSettings.duration.inMinutes).toList();

  setUp(() {
    repository = MockTimerSettingsHistoryRepository();
    timerSettingsCubit = MockTimerSettingsCubit();
    when(() => timerSettingsCubit.state).thenReturn(
      TimerSettingsState(
        timerSettings: TimerSettings(
          duration: const Duration(minutes: 20),
          lastUsed: DateTime(2026, 12, 2),
        ),
      ),
    );
  });

  TimerSettingsHistoryCubit build() => TimerSettingsHistoryCubit(
    timerSettingsHistoryRepository: repository,
    crashlyticsService: MockCrashlyticsService(),
    timerSettingsCubit: timerSettingsCubit,
  );

  blocTest<TimerSettingsHistoryCubit, TimerSettingsHistoryState>(
    'excludes the current settings and keeps up to five records',
    setUp: () => when(() => repository.query('p', limit: 6)).thenAnswer(
      (_) async => [10, 20, 30, 40, 50, 60].map(record).toList(),
    ),
    build: build,
    act: (cubit) => cubit.loadSettings('p'),
    expect: () => [
      const TimerSettingsHistoryState.loading(),
      predicate<TimerSettingsHistoryState>(
        (s) => listEquals(durations(s), [10, 30, 40, 50, 60]),
      ),
    ],
  );

  blocTest<TimerSettingsHistoryCubit, TimerSettingsHistoryState>(
    'caps the list at five when the current settings are not in history',
    setUp: () => when(() => repository.query('p', limit: 6)).thenAnswer(
      (_) async => [1, 2, 3, 4, 5, 6].map(record).toList(),
    ),
    build: build,
    act: (cubit) => cubit.loadSettings('p'),
    expect: () => [
      const TimerSettingsHistoryState.loading(),
      predicate<TimerSettingsHistoryState>(
        (s) => listEquals(durations(s), [1, 2, 3, 4, 5]),
      ),
    ],
  );
}
