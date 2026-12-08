// ignore_for_file: missing_override_of_must_be_overridden
import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:chanting/chanting.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/audio/default_app_audio_handler.dart';
import 'package:mocktail/mocktail.dart';
import 'package:timer/timer.dart';

class MockSoLoud extends Mock implements SoLoud {}

class MockAudioSession extends Mock implements AudioSession {}

/// Records play/pause and mirrors them in its playback state like the real handlers.
mixin _RecordingHandler on BaseAudioHandler {
  int plays = 0;
  int pauses = 0;

  @override
  Future<void> play() async {
    plays++;
    playbackState.add(playbackState.value.copyWith(playing: true));
  }

  @override
  Future<void> pause() async {
    pauses++;
    playbackState.add(playbackState.value.copyWith(playing: false));
  }

  @override
  Future<void> stop() async => playbackState.add(playbackState.value.copyWith(playing: false));

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class FakeTimerHandler extends BaseAudioHandler with _RecordingHandler implements SoTimerAudioHandler {}

class FakeChantingHandler extends BaseAudioHandler with _RecordingHandler implements SoLoudChantingAudioHandler {}

void main() {
  late MockSoLoud soloud;
  late StreamController<AudioInterruptionEvent> interruptions;
  late FakeTimerHandler timer;
  late FakeChantingHandler chanting;
  late DefaultAppAudioHandler handler;

  Future<void> interrupt(bool begin, AudioInterruptionType type) async {
    interruptions.add(AudioInterruptionEvent(begin, type));
    await pumpEventQueue();
  }

  setUp(() async {
    soloud = MockSoLoud();
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.getGlobalVolume()).thenReturn(0.8);
    final session = MockAudioSession();
    interruptions = StreamController<AudioInterruptionEvent>.broadcast();
    addTearDown(interruptions.close);
    when(() => session.interruptionEventStream).thenAnswer((_) => interruptions.stream);
    when(() => session.devicesChangedEventStream).thenAnswer((_) => const Stream.empty());
    when(() => session.becomingNoisyEventStream).thenAnswer((_) => const Stream.empty());

    timer = FakeTimerHandler();
    chanting = FakeChantingHandler();
    handler = DefaultAppAudioHandler(timer, chanting, soloud: soloud, session: Future.value(session));
    await pumpEventQueue();
  });

  test('a call pauses playback and resumes it when the system allows', () async {
    await handler.play();

    await interrupt(true, AudioInterruptionType.unknown);
    expect(timer.pauses, 1);
    expect(handler.playbackState.value.playing, isFalse);

    await interrupt(false, AudioInterruptionType.pause);
    expect(timer.plays, 2);
    expect(handler.playbackState.value.playing, isTrue);
  });

  test('the chanting player is paused the same way', () async {
    handler.switchToChantingAudioHandler();
    await pumpEventQueue();
    await handler.play();

    await interrupt(true, AudioInterruptionType.unknown);
    await interrupt(false, AudioInterruptionType.pause);

    expect(chanting.pauses, 1);
    expect(chanting.plays, 2);
  });

  test('stays paused when the system does not allow resuming', () async {
    await handler.play();

    await interrupt(true, AudioInterruptionType.unknown);
    await interrupt(false, AudioInterruptionType.unknown);

    expect(timer.plays, 1);
    expect(handler.playbackState.value.playing, isFalse);
  });

  test('does not resume what was already paused', () async {
    await interrupt(true, AudioInterruptionType.pause);
    await interrupt(false, AudioInterruptionType.pause);

    expect(timer.pauses, 0);
    expect(timer.plays, 0);
  });

  test('does not resume after the user stopped during the call', () async {
    await handler.play();
    await interrupt(true, AudioInterruptionType.unknown);

    await handler.stop();
    await interrupt(false, AudioInterruptionType.pause);

    expect(timer.plays, 1);
  });

  test('ducks the volume and restores it', () async {
    await interrupt(true, AudioInterruptionType.duck);
    verify(() => soloud.setGlobalVolume(0.8 * DefaultAppAudioHandler.duckedVolumeFactor)).called(1);

    await interrupt(false, AudioInterruptionType.duck);
    verify(() => soloud.setGlobalVolume(0.8)).called(1);
    expect(timer.pauses, 0);
  });
}
