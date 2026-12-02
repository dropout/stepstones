import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';

class ProfileSettingsButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final String? helperText;

  const ProfileSettingsButton({
    required this.text,
    required this.onTap,
    this.helperText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RawMaterialButton(
          padding: const EdgeInsets.symmetric(
            vertical: DesignSpec.space12,
            horizontal: DesignSpec.space20,
          ),
          onPressed: onTap,
          elevation: 0,
          hoverElevation: 0,
          focusElevation: 0,
          highlightElevation: 0,
          disabledElevation: 0,
          shape: const StadiumBorder(),
          // fillColor: (onTap == null) ? Color.lerp(bColor, Colors.black, 0.2) : bColor,
          fillColor: AppColors.backgroundPaperLight,
          clipBehavior: Clip.none,
          child: SizedBox(
            width: double.infinity,
            child: Text(
              text,
              textAlign: TextAlign.start,
              style: context.theme.textTheme.bodyLarge?.copyWith(
                fontWeight: .w600,
                color: Colors.black,
              ),
            ),
          ),
        ),
        Gap.small(),
        if (helperText != null) Padding(
          padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space20),
          child: Text(
            helperText!,
            style: context.theme.textTheme.bodyMedium?.copyWith(
              fontWeight: .w500,
            ),
          ),
        ),
      ],
    );
  }
}