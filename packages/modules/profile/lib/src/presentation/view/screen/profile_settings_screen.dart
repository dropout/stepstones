import 'package:get_it/get_it.dart';
import 'package:profile/l10n/profile_localizations.dart';
import 'package:profile/src/presentation/view/settings/profile_settings_form.dart';

import 'package:core/core.dart';
import 'package:profile/src/presentation/viewmodel/profile_edit_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:profile/src/public/model/profile.dart';

class ProfileSettingsScreen extends StatefulWidget {
  final String profileId;
  final ClearCacheCapability? clearCacheCapability;

  const ProfileSettingsScreen({
    required this.profileId,
    this.clearCacheCapability,
    super.key,
  });

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> with DefaultScreenSetupHelpersMixin {
  ProcessingState loadingState = ProcessingState.idle;
  final GlobalKey<FormBuilderState> formStateKey = GlobalKey<FormBuilderState>();

  void _onSave(BuildContext context, Profile profile) {
    FormBuilderState? formState = formStateKey.currentState;
    if (formState != null && formState.saveAndValidate()) {
      setState(() {
        loadingState = ProcessingState.processing;
      });
      context.read<ProfileEditCubit>().updateProfileSettings(
        profile: profile,
        settingsFormData: formState.value,
        onComplete: (_) {
          setState(() {
            loadingState = ProcessingState.completed;
          });
        },
        onError: (e, stack) {
          setState(() {
            loadingState = ProcessingState.idle;
          });
        },
      );
    }
  }

  void _onFormChanged(BuildContext context) {
    setState(() {
      loadingState = ProcessingState.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenTitle = ProfileLocalizations.of(context).profileSettings;
    return SmartBlocProvider<ProfileEditCubit, ProfileEditState>(
      create: (context) => GetIt.I<ProfileEditCubit>()..loadProfile(widget.profileId),
      builder: (context, state) => switch (state) {
        ProfileEditLoadingState() => DefaultScreenSetup.loading(title: screenTitle),
        ProfileEditErrorState() => DefaultScreenSetup.error(title: screenTitle),
        ProfileEditLoadedState() => DefaultScreenSetup(
          title: screenTitle,
          enableTitleSliver: true,
          slivers: [
            SliverSafeArea(
              top: false,
              bottom: false,
              minimum: const EdgeInsets.only(
                left: DesignSpec.space16,
                right: DesignSpec.space16,
              ),
              sliver: SliverToBoxAdapter(
                child: MaxwidthConstraints(
                  child: Column(
                    children: [
                      ProfileSettingsForm(
                        formStateKey: formStateKey,
                        profile: state.profile,
                        profileSettings: state.profile.settings,
                        clearCacheCapability: widget.clearCacheCapability,
                        onChanged: () => _onFormChanged(context),
                      ),
                      SeparatorGem(count: 1).reveal(7),                      
                      AppVersionNumber(),
                      Gap.large(),
                    ],
                  ),
                ),
              ),
            ),
          ],
          bottomAction: ProcessingActionButton(
            state: loadingState,
            label: ProfileLocalizations.of(context).profileSaveButtonIdle.toUpperCase(),
            processingLabel: ProfileLocalizations.of(context).profileSaveButtonSaving.toUpperCase(),
            completedLabel: ProfileLocalizations.of(context).profileSaveButtonSaved.toUpperCase(),
            haptic: PressHaptic.tap,
            onTap: () => _onSave(context, state.profile),
          ),
        ),
        _ => DefaultScreenSetup(
          title: ProfileLocalizations.of(context).editProfile,
          scrollPhysics: const NeverScrollableScrollPhysics(),
        ),
      },
    );
  }
}
