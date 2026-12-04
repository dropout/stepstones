import 'package:core/core.dart';

import 'package:profile/l10n/profile_localizations.dart';
import 'package:get_it/get_it.dart';

import 'package:profile/src/presentation/view/profile_edit_form.dart';
import 'package:profile/src/presentation/viewmodel/profile_edit_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:profile/src/public/model/profile.dart';

class const ProfileEditScreen({required final String profileId, super.key}) extends StatefulWidget {
  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> with DefaultScreenSetupHelpersMixin {
  ProcessingState state = ProcessingState.idle;
  final GlobalKey<FormBuilderState> formStateKey = GlobalKey<FormBuilderState>();
  void _onSave(BuildContext context, Profile profile) {
    FormBuilderState? formState = formStateKey.currentState;
    if (formState != null && formState.saveAndValidate()) {
      setState(() {
        state = ProcessingState.processing;
      });
      Map<String, dynamic>? values = formState.value;
      context.read<ProfileEditCubit>().updateProfile(
        profile: profile,
        formData: values,
        onComplete: (profile) {
          setState(() {
            state = ProcessingState.completed;
          });
          context.services.hapticsService.success();
        },
        onError: (e, stack) {
          setState(() {
            state = ProcessingState.idle;
          });
          context.services.hapticsService.error();
        },
      );
      context.services.hapticsService.tap();
    } else {
      context.services.hapticsService.error();
    }
  }

  void _onFormChanged(BuildContext context) {
    setState(() {
      state = ProcessingState.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SmartBlocProvider<ProfileEditCubit, ProfileEditState>(
      create: (context) => GetIt.I<ProfileEditCubit>()..loadProfile(widget.profileId),
      builder: (BuildContext context, ProfileEditState state) {
        switch (state) {
          case ProfileEditLoadingState():
            return _buildScaffold(
              context,
              DefaultScreenSetup(
                title: ProfileLocalizations.of(context).editProfile,
                scrollPhysics: const NeverScrollableScrollPhysics(),
                enableScaffolding: false,
                slivers: [buildLoadingSliver(context)],
              ),
            );
          case ProfileEditErrorState():
            return _buildScaffold(
              context,
              DefaultScreenSetup(
                title: ProfileLocalizations.of(context).editProfile,
                scrollPhysics: const NeverScrollableScrollPhysics(),
                enableScaffolding: false,
                slivers: [buildErrorSliver(context)],
              ),
            );
          case ProfileEditLoadedState():
            return DefaultScreenSetup(
              title: ProfileLocalizations.of(context).editProfile,
              bottomAction: ProcessingActionButton(
                state: this.state,
                label: ProfileLocalizations.of(context).profileSaveButtonIdle.toUpperCase(),
                processingLabel: ProfileLocalizations.of(context).profileSaveButtonSaving.toUpperCase(),
                completedLabel: ProfileLocalizations.of(context).profileSaveButtonSaved.toUpperCase(),
                onTap: () => _onSave(context, state.profile),
              ),
              slivers: [
                SliverSafeArea(
                  top: false,
                  bottom: false,
                  sliver: SliverToBoxAdapter(
                    child: MaxwidthConstraints(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space16),
                        child: ProfileEditForm(
                          profile: state.profile,
                          formStateKey: formStateKey,
                          onChanged: () => _onFormChanged(context),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          default:
            return DefaultScreenSetup(
              title: ProfileLocalizations.of(context).editProfile,
              scrollPhysics: const NeverScrollableScrollPhysics(),
            );
        }
      },
    );
  }

  Widget _buildScaffold(BuildContext context, Widget content) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: content,
    );
  }
}
