import 'package:chanting/src/domain/entity/chant_playback_state_entity.dart';
import 'package:chanting/src/domain/entity/chant_playlist_item_entity.dart';
import 'package:chanting/src/domain/entity/chant_track_entity.dart';
import 'package:chanting/src/domain/entity/chanting_state_entity.dart';
import 'package:chanting/src/presentation/view/player/player_controls.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const playlist = [
    ChantPlaylistItemEntity(
      id: 'first',
      chantId: 'first',
      name: 'First chant',
      blurHash: '',
      order: 0,
      duration: Duration(minutes: 1),
    ),
    ChantPlaylistItemEntity(
      id: 'second',
      chantId: 'second',
      name: 'Second chant',
      blurHash: '',
      order: 1,
      duration: Duration(minutes: 2),
    ),
  ];

  ChantingStateEntity stateWithTitle(String? title, {int queueIndex = 0}) {
    return ChantingStateEntity(
      playlist: playlist,
      playbackState: ChantPlaybackStateEntity(
        updateTime: DateTime(2026),
        queueIndex: queueIndex,
      ),
      mediaItem: title == null
          ? null
          : ChantTrackEntity(
              id: title == 'First chant' ? 'first' : 'second',
              title: title,
            ),
      loadingState: ProcessingState.completed,
    );
  }

  Widget controls(ChantingStateEntity state) {
    return MaterialApp(
      theme: DesignSpec().themeData,
      home: Scaffold(
        body: PlayerControls(
          chantingState: state,
          onNextPressed: null,
          onPlayPausePressed: () {},
          onPreviousPressed: null,
          onPlaylistPressed: () {},
        ),
      ),
    );
  }

  testWidgets('title info animates from a collapsed state', (tester) async {
    await tester.pumpWidget(controls(stateWithTitle(null)));

    expect(
      tester
          .getSize(find.byKey(const ValueKey<String>('player-title-info-area')))
          .height,
      0,
    );

    await tester.pumpWidget(controls(stateWithTitle('First chant')));
    await tester.pump(Durations.medium2 ~/ 2);

    expect(find.text('First chant'), findsOneWidget);
    final intermediateHeight = tester
        .getSize(find.byKey(const ValueKey<String>('player-title-info-area')))
        .height;
    expect(intermediateHeight, greaterThan(0));

    await tester.pumpAndSettle();
    final finalHeight = tester
        .getSize(find.byKey(const ValueKey<String>('player-title-info-area')))
        .height;
    expect(finalHeight, greaterThan(intermediateHeight));
  });

  testWidgets(
    'changing title replaces the previous title through the switcher',
    (tester) async {
      await tester.pumpWidget(controls(stateWithTitle('First chant')));
      await tester.pumpWidget(controls(stateWithTitle('Second chant')));
      await tester.pump();

      expect(find.text('First chant'), findsOneWidget);
      expect(find.text('Second chant'), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.text('First chant'), findsNothing);
      expect(find.text('Second chant'), findsOneWidget);
    },
  );

  testWidgets('queue index update does not animate the title twice', (
    tester,
  ) async {
    await tester.pumpWidget(controls(stateWithTitle('First chant')));
    await tester.pumpAndSettle();

    await tester.pumpWidget(
      controls(stateWithTitle('First chant', queueIndex: 1)),
    );
    await tester.pump();

    expect(find.text('First chant'), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.text('2 / 2'), findsNothing);

    await tester.pumpWidget(
      controls(stateWithTitle('Second chant', queueIndex: 1)),
    );
    await tester.pump(Durations.medium2 ~/ 2);

    expect(find.text('Second chant'), findsOneWidget);
    expect(find.text('2 / 2'), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('First chant'), findsNothing);
    expect(find.text('Second chant'), findsOneWidget);
  });
}
