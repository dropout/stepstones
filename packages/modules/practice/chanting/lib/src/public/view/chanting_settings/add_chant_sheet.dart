import 'package:chanting/l10n/chanting_localizations.dart';
import 'package:chanting/src/chanting_module.dart';
import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class AddChantSheet extends StatefulWidget {
  final List<Chant> availableChants;
  final void Function(Chant chant)? onChantSelected;

  const AddChantSheet({
    required this.availableChants,
    this.onChantSelected,
    super.key,
  });

  @override
  State<AddChantSheet> createState() => _AddChantSheetState();
}

class _AddChantSheetState extends State<AddChantSheet> {
  void _onListItemTap(Chant chant) {
    widget.onChantSelected?.call(chant);
  }

  void _onOkayPressed(BuildContext context) {
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: DesignSpec.space16),
              child: Text(
                ChantingLocalizations.of(context).chantingAddChantSheetTitle,
                textAlign: TextAlign.center,
                style: context.theme.textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: DesignSpec.space16,
                ),
                child: switch (widget.availableChants.isEmpty) {
                  true => buildEmptyState(context),
                  false => buildChantsAvailableState(context),
                },
              ),
            ),
            BottomAction.spacer(context),
          ],
        ),
        BottomAction(
          child: AppButton.large(
            onTap: () => _onOkayPressed(context),
            text: context.coreL10n.close.toUpperCase(),
          ),
        ),
      ],
    );
  }

  Widget buildEmptyState(BuildContext context) {
    return Center(
      child: Text(
        ChantingLocalizations.of(context).chantingAddChantSheetEmptyState,
        textAlign: TextAlign.center,
        style: context.theme.textTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildChantsAvailableState(BuildContext context) {
    return InsetSurface(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space12),
        child: GridView.builder(
          padding: const EdgeInsets.symmetric(vertical: DesignSpec.space12),
          itemCount: widget.availableChants.length,
          // Single column on phones, two or more on wider sheets.
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: DesignSpec.breakpointXs,
            mainAxisExtent: 200,
            mainAxisSpacing: DesignSpec.space8,
            crossAxisSpacing: DesignSpec.space8,
          ),
          itemBuilder: (context, index) {
            final chant = widget.availableChants[index];
            return ChantListItem(
              chant: chant,
              onTap: () => _onListItemTap(chant),
            );
          },
        ),
      ),
    );
  }
}

class _AddChantButton extends StatefulWidget {
  const _AddChantButton({required this.onTap});

  final VoidCallback? onTap;

  @override
  State<_AddChantButton> createState() => _AddChantButtonState();
}

class _AddChantButtonState extends State<_AddChantButton> {
  static const double _minHeight = 24.0;
  static const double _iconSize = 18.0;

  bool _showCheckIcon = false;

  Future<void> _handleTap() async {
    widget.onTap?.call();
    setState(() {
      _showCheckIcon = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) {
      return;
    }

    setState(() {
      _showCheckIcon = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ChantingLocalizations.of(context);
    final foreground = _showCheckIcon ? AppColors.buttonForeground : Colors.black;
    return Pressable(
      // Inert while showing the added state, so a double tap adds once.
      onTap: _showCheckIcon ? null : _handleTap,
      child: AnimatedContainer(
        duration: Durations.short4,
        constraints: const BoxConstraints(minHeight: _minHeight),
        padding: const EdgeInsets.symmetric(
          horizontal: DesignSpec.space12,
          vertical: DesignSpec.space8,
        ),
        decoration: ShapeDecoration(
          shape: const StadiumBorder(),
          color: _showCheckIcon ? AppColors.buttonBackground : AppColors.gold,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _showCheckIcon ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
              size: _iconSize,
              color: foreground,
            ),
            const Gap(size: DesignSpec.space8),
            Text(
              (_showCheckIcon ? l10n.chantingAddChantListItemAddedAction : l10n.chantingAddChantListItemAddAction)
                  .toUpperCase(),
              style: context.theme.textTheme.labelSmall!.copyWith(
                color: foreground,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChantListItem extends StatelessWidget {
  final Chant chant;
  final VoidCallback? onTap;

  const ChantListItem({required this.chant, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 200,
      child: Stack(
        children: [
          AppCachedNetworkImage(
            imagePath: '/chants/${chant.id}/cover.jpg',
            blurHash: chant.blurHash,
            resourceResolver: context.services.resourceResolver,
            borderRadius: DesignSpec.borderRadiusMd,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: DesignSpec.space8,
                horizontal: DesignSpec.space12,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(DesignSpec.borderRadiusMd),
                ),
              ),
              child: Text(
                chant.name,
                style: context.theme.textTheme.titleSmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(top: 8, right: 8, child: _AddChantButton(onTap: onTap)),
        ],
      ),
    );
  }
}
