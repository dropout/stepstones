import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class ProfileSettingsSwitch extends StatelessWidget {
  final String title;
  final String name;
  final String? helperText;
  final bool initialValue;
  final ValueChanged<bool?>? onChanged;

  const ProfileSettingsSwitch({
    required this.title,
    required this.name,
    required this.initialValue,
    this.helperText,
    this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            // color: AppColors.backgroundPaperLight,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              // horizontal: DesignSpec.space20,
            ),
            child: Wrap(
              children: [
                FormBuilderSwitch(
                  name: name,
                  title: Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: .w600
                    ),
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: DesignSpec.space20,
                      vertical: DesignSpec.space16,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    fillColor: AppColors.backgroundPaperLight,
                    filled: true,
                    helperStyle: Theme.of(context).textTheme.bodyLarge,
                  ),
                  initialValue: initialValue,
                  onChanged: (value) {
                    context.hapticsTap();
                    onChanged?.call(value);
                  },
                ),
              ],
            ),
          ),
        ),
        Gap.small(),
        if (helperText != null)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSpec.space20,
            ),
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
