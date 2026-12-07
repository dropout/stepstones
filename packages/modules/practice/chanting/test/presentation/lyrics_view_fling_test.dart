import 'package:chanting/src/domain/entity/chant_playback_state_entity.dart';
import 'package:chanting/src/domain/entity/chanting_state_entity.dart';
import 'package:chanting/src/domain/entity/lyrics_document_entity.dart';
import 'package:chanting/src/domain/entity/lyrics_line_entity.dart';
import 'package:chanting/src/domain/entity/lyrics_word_entity.dart';
import 'package:chanting/src/presentation/view/player/chanting_player_view.dart';
import 'package:chanting/src/presentation/view/player/lyric_focus.dart';
import 'package:chanting/src/presentation/view/player/lyrics_effects_config.dart';
import 'package:chanting/src/presentation/view/player/lyrics_view.dart';
import 'package:chanting/src/presentation/viewmodel/chanting_cubit.dart';
import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockChantingCubit extends Mock implements ChantingCubit {}

const _topOffset = 200.0;

void main() {
  late _MockChantingCubit cubit;
  late List<int> seeks;

  // Playback is paused, as it is after any manual scroll.
  final state = ChantingStateEntity(
    playbackState: ChantPlaybackStateEntity(updateTime: DateTime(2026)),
    lyricsLoadingState: ProcessingState.completed,
    lyricsDocument: LyricsDocumentEntity(
      lines: [
        for (var i = 0; i < 200; i++)
          LyricsLineEntity(
            text: 'line $i',
            start: Duration(seconds: i * 2),
            end: Duration(seconds: i * 2 + 2),
            words: [
              LyricsWordEntity(
                text: 'line $i',
                start: Duration(seconds: i * 2),
                end: Duration(seconds: i * 2 + 2),
              ),
            ],
          ),
      ],
    ),
  );

  setUp(() {
    cubit = _MockChantingCubit();
    seeks = [];
    when(() => cubit.stream).thenAnswer((_) => const Stream.empty());
    when(() => cubit.state).thenReturn(state);
    when(cubit.pause).thenAnswer((_) async {});
    when(() => cubit.seekToLine(any())).thenAnswer((inv) async => seeks.add(inv.positionalArguments.first as int));
  });

  Future<Offset> pumpLyrics(
    WidgetTester tester, {
    LyricsEffectsConfig effects = LyricsEffectsConfig.disabled,
    ChantingStateEntity? chantingState,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: DesignSpec().themeData,
        home: BlocProvider<ChantingCubit>.value(
          value: cubit,
          child: Center(
            child: SizedBox(
              width: 390,
              height: 700,
              child: LyricsView(
                chantingState: chantingState ?? state,
                maxWidth: 390,
                topOffset: _topOffset,
                effects: effects,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return tester.getCenter(find.byType(LyricsView));
  }

  Future<void> pumpFrames(WidgetTester tester, int count) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
  }

  /// The line closest to the top offset once everything has settled.
  String restingLine(WidgetTester tester) {
    final anchor = tester.getTopLeft(find.byType(LyricsView)).dy + _topOffset;
    double distance(String text) => (tester.getTopLeft(find.text(text)).dy - anchor).abs();
    final texts = find.textContaining(RegExp(r'^line \d+$')).evaluate().map((e) => (e.widget as Text).data!);
    return texts.reduce((a, b) => distance(a) <= distance(b) ? a : b);
  }

  testWidgets('a second fling that interrupts the first seeks to the line it rests on', (tester) async {
    final center = await pumpLyrics(tester);

    await tester.flingFrom(center, const Offset(0, -300), 6000);
    await pumpFrames(tester, 10);
    await tester.flingFrom(center, const Offset(0, -300), 6000);
    await tester.pumpAndSettle();

    final resting = restingLine(tester);
    expect(resting, isNot('line 0'));
    expect('line ${seeks.last}', resting);
  });

  testWidgets('a tap that stops a fling seeks to the line it rests on', (tester) async {
    final center = await pumpLyrics(tester);

    await tester.flingFrom(center, const Offset(0, -300), 6000);
    await pumpFrames(tester, 10);
    final seeksBeforeTouch = seeks.length;
    final gesture = await tester.startGesture(center);
    await pumpFrames(tester, 5);
    expect(seeks.length, seeksBeforeTouch, reason: 'nothing is decided while the finger is down');
    await gesture.up();
    await tester.pumpAndSettle();

    expect(seeks.length, greaterThan(seeksBeforeTouch));
    expect('line ${seeks.last}', restingLine(tester));
  });

  testWidgets('after a far fling the active line is painted at the top offset', (tester) async {
    // The player's worm delay reaches its cap 20 lines below the anchor.
    await pumpLyrics(tester, effects: ChantingPlayerView.lyricsEffectsConfig);
    await pumpLyrics(
      tester,
      effects: ChantingPlayerView.lyricsEffectsConfig,
      chantingState: state.copyWith(
        activeLineIndex: 3,
        playbackState: state.playbackState.copyWith(playing: true),
      ),
    );
    final center = tester.getCenter(find.byType(LyricsView));
    await tester.pumpAndSettle();

    await tester.flingFrom(center, const Offset(0, -300), 6000);
    await tester.pumpAndSettle();

    final active = seeks.last;
    expect(active, greaterThan(3 + 20));
    final viewTop = tester.getTopLeft(find.byType(LyricsView)).dy;
    final activeTop = tester.getTopLeft(find.byWidgetPredicate((w) => w is LyricFocus && w.index == active)).dy;
    expect(activeTop - viewTop, moreOrLessEquals(_topOffset, epsilon: 1));
  });
}
