import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';

class AddChantButton extends StatelessWidget {
  final VoidCallback onTap;

  const AddChantButton({required this.onTap, super.key});

  static const double _size = 52.0;
  static const double _iconSize = 36.0;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: const DecoratedBox(
        decoration: ShapeDecoration(
          shape: CircleBorder(),
          color: AppColors.buttonBackground,
        ),
        child: SizedBox.square(
          dimension: _size,
          child: Icon(Icons.add_rounded, size: _iconSize, color: AppColors.buttonForeground),
        ),
      ),
    );
  }
}
