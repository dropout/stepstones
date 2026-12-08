import 'package:profile/l10n/profile_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import 'package:core/core.dart';
import 'package:profile/src/presentation/view/form_builder_profile_image_picker.dart';
import 'package:profile/src/public/model/profile.dart';

/// Photo and name inputs; must be placed inside a [FormBuilder].
class ProfileBasicsFields extends StatefulWidget {
  final Profile profile;
  final GlobalKey<FormBuilderState> formStateKey;

  const ProfileBasicsFields({required this.profile, required this.formStateKey, super.key});

  @override
  State<ProfileBasicsFields> createState() => _ProfileBasicsFieldsState();
}

class _ProfileBasicsFieldsState extends State<ProfileBasicsFields> {
  late String _firstName = widget.profile.firstName;
  late String _lastName = widget.profile.lastName;

  // Drives the placeholder initial without rebuilding the text inputs.
  late final ValueNotifier<String> _displayName = ValueNotifier(_composeDisplayName());

  Profile get profile => widget.profile;

  String _composeDisplayName() => '$_firstName $_lastName';

  @override
  void dispose() {
    _displayName.dispose();
    super.dispose();
  }

  void _onFirstNameChanged(String? value) {
    _firstName = value ?? '';
    _displayName.value = _composeDisplayName();
    widget.formStateKey.currentState?.fields['firstName']?.validate();
  }

  void _onLastNameChanged(String? value) {
    _lastName = value ?? '';
    _displayName.value = _composeDisplayName();
    widget.formStateKey.currentState?.fields['lastName']?.validate();
  }

  void _showImageErrorSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ProfileLocalizations.of(context).profileImageUploadError),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _onProfileImagePickerError(BuildContext context, ProfileImagePickerError errorType, dynamic error) {
    switch (errorType) {
      case ProfileImagePickerError.photoAccessDenied:
        showAppDialog(context, const PhotoAccessDeniedDialog());
        break;
      case ProfileImagePickerError.notSafeImage:
        showAppDialog(context, const ImageUploadNotSafeDialog());
      default:
        _showImageErrorSnackBar(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ProfileLocalizations.of(context).profileImageLabel,
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(fontWeight: FontWeight.w500, color: AppColors.charcoal),
        ),
        Gap.xs(),
        ValueListenableBuilder<String>(
          valueListenable: _displayName,
          builder: (context, displayName, _) => FormBuilderProfileImagePicker(
            key: const Key('profile_edit_form_image_picker'),
            name: 'imageData',
            label: ProfileLocalizations.of(context).profileImageLabel,
            profile: profile,
            displayName: displayName,
            onError: (errorType, error) => _onProfileImagePickerError(context, errorType, error),
          ),
        ),
        Gap.medium(),
        ..._buildNameInputs(context),
      ],
    );
  }

  // First name first or last name first depending on locale
  List<Widget> _buildNameInputs(BuildContext context) {
    final l10n = ProfileLocalizations.of(context);
    final lastNameFirst = Localizations.localeOf(context).languageCode.toLowerCase() == 'hu';


    return lastNameFirst
        ? [_buildLastname(.next, l10n), Gap.medium(), _buildFirstname(.done, l10n)]
        : [_buildFirstname(.next, l10n), Gap.medium(), _buildLastname(.done, l10n)];
  }

  Widget _buildLastname(TextInputAction action, ProfileLocalizations l10n) => AppTextInput(
    name: 'lastName',
    keyboardType: .name,
    textInputAction: action,
    label: l10n.profileLastnameLabel,
    key: const Key('profile_edit_form_last_name_input'),
    initialValue: profile.lastName,
    validator: FormBuilderValidators.compose([FormBuilderValidators.required()]),
    onChanged: _onLastNameChanged,
  );

  Widget _buildFirstname(TextInputAction action, ProfileLocalizations l10n) => AppTextInput(
    name: 'firstName',
    keyboardType: .name,
    textInputAction: action,
    label: l10n.profileFirstnameLabel,
    key: const Key('profile_edit_form_first_name_input'),
    initialValue: profile.firstName,
    validator: FormBuilderValidators.compose([FormBuilderValidators.required()]),
    onChanged: _onFirstNameChanged,
  );

}
