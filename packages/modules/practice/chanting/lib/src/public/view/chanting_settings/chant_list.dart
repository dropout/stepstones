import 'package:material_ui/material_ui.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'package:core/core.dart';
import 'package:chanting/src/public/view/chanting_settings/chant_card.dart';
import 'package:chanting/l10n/chanting_localizations.dart';
import 'package:chanting/src/public/model/chant_playlist_item.dart';

class const ChantList({
  required final List<ChantPlaylistItem> chants,
  required final void Function(int oldIndex, int newIndex) onReorder,
  required final VoidCallback onAddChant,
  required final void Function(ChantPlaylistItem, int) onChantRemoved,
  final double fadeExtent = 24.0,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (chants.isEmpty) return buildEmpty(context);
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        final fade = fadeExtent / bounds.height;
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [
            Colors.transparent,
            Colors.black,
            Colors.black,
            Colors.transparent,
          ],
          stops: [0, fade, 1 - fade, 1],
        ).createShader(bounds);
      },
      child: buildList(context).reveal(2),
    );
  }

  Widget buildList(BuildContext context) {
    return ReorderableListView.builder(
      shrinkWrap: true,
      // Every item carries an 8px bottom gap so removals never change neighbours' padding.
      padding: const EdgeInsets.only(
        top: DesignSpec.space16,
        bottom: DesignSpec.space16 - DesignSpec.space8,
      ),
      buildDefaultDragHandles: false,
      itemCount: chants.length,
      onReorderItem: (oldIndex, newIndex) => onReorder(oldIndex, newIndex),
      itemBuilder: (context, index) => buildPlaylistItem(context, chants[index], index),
      proxyDecorator: (child, index, animation) {
        return AnimatedBuilder(
          animation: animation,
          builder: (BuildContext context, Widget? animatedChild) {
            return Material(color: Colors.transparent, child: animatedChild);
          },
          child: child,
        );
      },
    );
  }

  Widget buildEmpty(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          ChantingLocalizations.of(context).chantingPlaylistEmptyTitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w800),
        ).reveal(2),
        Gap.small(),
        Text(
          ChantingLocalizations.of(
            context,
          ).chantingPlaylistEmptyDescription,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w800),
        ).reveal(3),
      ],
    );
  }

  Widget buildPlaylistItem(
    BuildContext context,
    ChantPlaylistItem chant,
    int index,
  ) {
    final enableDragging = chants.length > 1;

    return Slidable(
      closeOnScroll: true,
      key: ValueKey(chant.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            // Auto-close would cancel the dismiss animation started in onPressed.
            autoClose: false,
            onPressed: (slidableContext) {
              context.services.hapticsService.success();
              // Slide out and collapse first so the list doesn't jump; remove from state once done.
              Slidable.of(slidableContext)?.dismiss(
                ResizeRequest(
                  const Duration(milliseconds: 250),
                  () => onChantRemoved(chant, index),
                ),
              );
            },
            backgroundColor: Colors.transparent,
            // foregroundColor: Colors.white,
            padding: EdgeInsets.only(
              left: DesignSpec.space8,
              // right: DesignSpec.space8,
              bottom: DesignSpec.space8,
            ),
            child: const DynamicSlideActionIcon(),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: DesignSpec.space8),
        child: ChantCard(
          key: ValueKey(chant.id),
          index: index,
          chantViewModel: chant,
          imageDimension: 80,
          trailing: SizedBox.square(
            dimension: 48,
            child: ReorderableDragStartListener(
              enabled: enableDragging,
              index: index,
              child: enableDragging ? const Icon(Icons.drag_handle) : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}

class DynamicSlideActionIcon extends StatefulWidget {
  const DynamicSlideActionIcon({super.key});

  @override
  State<DynamicSlideActionIcon> createState() => _DynamicSlideActionIconState();
}

class _DynamicSlideActionIconState extends State<DynamicSlideActionIcon> {
  static const _visibleThreshold = 0.25;
  static const _dismissFadeEnd = 0.6;

  Animation<double>? _slideAnimation;
  bool _actionWasVisible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final nextAnimation = Slidable.of(context)?.animation;
    if (identical(nextAnimation, _slideAnimation)) return;

    _slideAnimation?.removeListener(_handleSlideChanged);
    _slideAnimation = nextAnimation;
    _actionWasVisible = (nextAnimation?.value ?? 0) >= _visibleThreshold;
    _slideAnimation?.addListener(_handleSlideChanged);
  }

  void _handleSlideChanged() {
    final isVisible = (_slideAnimation?.value ?? 0) >= _visibleThreshold;

    if (isVisible && !_actionWasVisible) {
      context.hapticsTap();
    }

    _actionWasVisible = isVisible;
  }

  @override
  void dispose() {
    _slideAnimation?.removeListener(_handleSlideChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animation = _slideAnimation;
    if (animation == null) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final ratio = animation.value;
        // Past the open extent only happens while dismissing, so play the reveal in reverse.
        final value =
            (ratio <= _visibleThreshold
                    ? ratio.remapAndClamp(0.0, _visibleThreshold, 0.0, 1.0)
                    : ratio.remapAndClamp(_visibleThreshold, _dismissFadeEnd, 1.0, 0.0))
                .toDouble();

        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: value,
            // child: /* your existing icon container */,

            child: Container(
              decoration: ShapeDecoration(
                shape: RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.circular(
                    DesignSpec.borderRadiusLg,
                  ),
                ),
                color: context.theme.colorScheme.error,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.delete_forever,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        );
      },
    );
  }
}
