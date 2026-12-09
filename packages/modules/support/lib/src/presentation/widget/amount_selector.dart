import 'package:core/core.dart';
import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:material_ui/material_ui.dart';

/// Tip choices labelled with the store's localized prices.
class AmountSelector extends StatelessWidget {
  final List<SupportProductEntity> tips;
  final String? selectedTipId;
  final ValueChanged<String>? onSelect;

  const AmountSelector({
    required this.tips,
    this.selectedTipId,
    this.onSelect,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: DesignSpec.space16,
      runSpacing: DesignSpec.space16,
      children: [
        for (final tip in tips)
          AmountSelectorItem(
            key: Key('amount_selector_item_${tip.id}'),
            text: tip.priceLabel,
            isSelected: tip.id == selectedTipId,
            onTap: onSelect == null ? null : () => onSelect!(tip.id),
          ),
      ],
    );
  }
}

class AmountSelectorItem extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback? onTap;

  const AmountSelectorItem({
    required this.text,
    this.isSelected = false,
    this.onTap,
    super.key,
  });

  void _tapped(BuildContext context) {
    if (onTap != null) {
      onTap!.call();
      context.hapticsTap();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bColor = isSelected ? AppColors.redAccent : Colors.black;
    final fColor = Colors.white;

    return GestureDetector(
      onTap: () => _tapped(context),
      child: AnimatedContainer(
        duration: Durations.short4,
        constraints: BoxConstraints(minWidth: 96),
        padding: EdgeInsets.symmetric(
          vertical: DesignSpec.space12,
          horizontal: DesignSpec.space16,
        ),
        decoration: BoxDecoration(
          color: bColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: context.theme.textTheme.titleMedium!.copyWith(
            color: fColor,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
