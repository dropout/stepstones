import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:session/src/domain/entity/session_entity.dart';
import 'package:session/src/domain/usecase/record_completed_session_use_case.dart';

import '../../session_mock_definitions.dart';

void main() {
  late MockSessionAppPort port;
  late MockSessionRepostiory repository;
  late RecordCompletedSessionUseCase useCase;

  final session = SessionEntity(
    id: 'session-1',
    type: .chanting,
    startTime: DateTime(2026, 1, 2, 10),
    endTime: DateTime(2026, 1, 2, 10, 20),
    duration: const Duration(minutes: 20),
    completedChantIds: const ['chant-1', 'chant-2'],
  );

  setUpAll(() => registerFallbackValue(session));

  setUp(() {
    port = MockSessionAppPort();
    repository = MockSessionRepostiory();
    useCase = RecordCompletedSessionUseCase(
      sessionRepository: repository,
      sessionAppPort: port,
    );
    when(() => repository.create(any(), any())).thenAnswer((_) async {});
    when(() => port.logMindfulMinutes(any(), any())).thenAnswer((_) async {});
  });

  test('creates the session with type and chants, then logs mindful minutes', () async {
    when(() => port.isMindfulMinutesAuthorized()).thenAnswer((_) async => true);

    await useCase.execute('profile-1', session);

    verifyInOrder([
      () => repository.create('profile-1', session),
      () => port.isMindfulMinutesAuthorized(),
      () => port.logMindfulMinutes(session.startTime, session.endTime),
    ]);
  });

  test('skips mindful minutes when not authorized', () async {
    when(() => port.isMindfulMinutesAuthorized()).thenAnswer((_) async => false);

    await useCase.execute('profile-1', session);

    verify(() => repository.create('profile-1', session)).called(1);
    verifyNever(() => port.logMindfulMinutes(any(), any()));
  });
}
