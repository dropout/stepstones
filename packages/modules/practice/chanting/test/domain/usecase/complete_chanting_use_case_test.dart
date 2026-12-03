import 'package:chanting/src/domain/entity/chant_playback_state_entity.dart';
import 'package:chanting/src/domain/entity/chanting_state_entity.dart';
import 'package:chanting/src/domain/usecase/complete_chanting_use_case.dart';
import 'package:clock/clock.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../chanting_mock_definitions.dart';

void main() {
  late MockIdGeneratorService idGenerator;
  late MockChantingAppPort port;
  late CompleteChantingUseCase useCase;
  final start = DateTime(2026, 1, 1, 10);
  final now = DateTime(2026, 1, 1, 10, 10);

  ChantingStateEntity buildState() => ChantingStateEntity(
    playbackState: ChantPlaybackStateEntity(updateTime: start),
    startTime: start,
    elapsedSessionTime: const Duration(minutes: 10),
    completedChantIds: const ['a', 'b'],
    completedChantsElapsedTime: const Duration(minutes: 10),
    lastChantCompletedAt: now,
  );

  void stubAuth({required bool signedIn}) => when(
    () => port.getAuthSession(),
  ).thenAnswer((_) async => (userId: signedIn ? 'user' : null, isAuthenticated: signedIn));

  setUpAll(() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(<String>[]);
  });

  setUp(() {
    idGenerator = MockIdGeneratorService();
    port = MockChantingAppPort();
    when(() => idGenerator.sessionId()).thenReturn('sid');
    when(
      () => port.publishSessionCompleted(
        sessionId: any(named: 'sessionId'),
        profileId: any(named: 'profileId'),
        startTime: any(named: 'startTime'),
        endTime: any(named: 'endTime'),
        duration: any(named: 'duration'),
        completedChantIds: any(named: 'completedChantIds'),
      ),
    ).thenAnswer((_) async {});
    useCase = CompleteChantingUseCase(idGeneratorService: idGenerator, chantingAppPort: port);
  });

  test('publishes once when signed in and returns the same id', () async {
    stubAuth(signedIn: true);
    final result = await withClock(Clock.fixed(now), () => useCase.execute(buildState()));

    expect(result.sessionId, 'sid');
    expect(result.state.endTime, now);
    verify(
      () => port.publishSessionCompleted(
        sessionId: 'sid',
        profileId: 'user',
        startTime: start,
        endTime: now,
        duration: const Duration(minutes: 10),
        completedChantIds: ['a', 'b'],
      ),
    ).called(1);
  });

  test('does not publish when signed out but still returns an id', () async {
    stubAuth(signedIn: false);
    final result = await withClock(Clock.fixed(now), () => useCase.execute(buildState()));

    expect(result.sessionId, 'sid');
    verifyNever(
      () => port.publishSessionCompleted(
        sessionId: any(named: 'sessionId'),
        profileId: any(named: 'profileId'),
        startTime: any(named: 'startTime'),
        endTime: any(named: 'endTime'),
        duration: any(named: 'duration'),
        completedChantIds: any(named: 'completedChantIds'),
      ),
    );
  });

  test('finishing before the playlist ends publishes only the finished chants', () async {
    stubAuth(signedIn: true);
    final completedAt = DateTime(2026, 1, 1, 10, 5);
    final state = buildState().copyWith(
      completedChantIds: ['a'],
      completedChantsElapsedTime: const Duration(minutes: 5),
      lastChantCompletedAt: completedAt,
    );
    final result = await useCase.execute(state);

    expect(result.duration, const Duration(minutes: 5));
    expect(result.completedChantIds, ['a']);
    verify(
      () => port.publishSessionCompleted(
        sessionId: 'sid',
        profileId: 'user',
        startTime: start,
        endTime: completedAt,
        duration: const Duration(minutes: 5),
        completedChantIds: ['a'],
      ),
    ).called(1);
  });

  test('publish failure is returned, not thrown, and keeps the session', () async {
    stubAuth(signedIn: true);
    final error = Exception('boom');
    when(
      () => port.publishSessionCompleted(
        sessionId: any(named: 'sessionId'),
        profileId: any(named: 'profileId'),
        startTime: any(named: 'startTime'),
        endTime: any(named: 'endTime'),
        duration: any(named: 'duration'),
        completedChantIds: any(named: 'completedChantIds'),
      ),
    ).thenThrow(error);

    final result = await useCase.execute(buildState());

    expect(result.sessionId, 'sid');
    expect(result.publishError, error);
    expect(result.publishStackTrace, isNotNull);
  });
}
