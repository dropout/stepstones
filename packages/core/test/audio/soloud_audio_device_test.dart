// ignore_for_file: missing_override_of_must_be_overridden
import 'package:core/core.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSoLoud extends Mock implements SoLoud {}

void main() {
  late MockSoLoud soloud;

  setUp(() {
    soloud = MockSoLoud();
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.startAudioDevice()).thenAnswer((_) async {});
  });

  test('starts a stopped device', () async {
    when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.stopped);

    await soloud.ensureAudioDeviceStarted();

    verify(() => soloud.startAudioDevice()).called(1);
  });

  test('leaves a running device alone', () async {
    when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.started);

    await soloud.ensureAudioDeviceStarted();

    verifyNever(() => soloud.startAudioDevice());
  });

  test('does nothing when the engine is not initialized', () async {
    when(() => soloud.isInitialized).thenReturn(false);

    await soloud.ensureAudioDeviceStarted();

    verifyNever(() => soloud.getAudioDeviceState());
    verifyNever(() => soloud.startAudioDevice());
  });

  test('swallows a device that still fails to start', () async {
    when(() => soloud.getAudioDeviceState()).thenReturn(AudioDeviceState.stopped);
    when(() => soloud.startAudioDevice()).thenThrow(const SoLoudAudioDeviceFailedToStartCppException());

    await expectLater(soloud.ensureAudioDeviceStarted(), completes);
  });
}
