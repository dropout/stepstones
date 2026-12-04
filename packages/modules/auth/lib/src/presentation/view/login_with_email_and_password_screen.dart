import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'package:core/core.dart';
import 'package:auth/l10n/auth_localizations.dart';
import 'package:auth/src/presentation/view/login_with_email_and_password/login_with_email_and_password_form.dart';

class LoginWithEmailAndPasswordScreen extends StatefulWidget {
  const LoginWithEmailAndPasswordScreen({super.key});

  @override
  State<LoginWithEmailAndPasswordScreen> createState() =>
      _LoginWithEmailAndPasswordScreenState();
}

class _LoginWithEmailAndPasswordScreenState
    extends State<LoginWithEmailAndPasswordScreen> {
  ProcessingState state = ProcessingState.idle;
  final GlobalKey<FormBuilderState> formStateKey =
      GlobalKey<FormBuilderState>();

  void _onSigninTap(BuildContext context) {
    FormBuilderState? formState = formStateKey.currentState;
    if (formState != null && formState.saveAndValidate()) {
      setState(() {
        state = ProcessingState.processing;
      });
      Map<String, dynamic>? values = formState.value;
      final email = values['email'] as String;
      final password = values['password'] as String;
      context.read<AuthStateCubit>().signinWithEmailAndPassword(
        email: email,
        password: password,
        onComplete: (userId) {
          context.services.profileNavigator.navigateToProfile(userId, type: .go);          
        },
      );
    }
  }

  void _onSignupTap(BuildContext context) {
    FormBuilderState? formState = formStateKey.currentState;
    if (formState != null && formState.saveAndValidate()) {
      Map<String, dynamic>? values = formState.value;
      final email = values['email'] as String;
      final password = values['password'] as String;    
      context.read<AuthStateCubit>().signupWithEmailAndPassword(
        email: email,
        password: password,
      );
    }
  }

  void _onFormChanged(BuildContext context) {
    setState(() {
      state = ProcessingState.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultScreenSetup(
      key: const Key('login_with_email_and_password_screen'),
      title: AuthLocalizations.of(context).loginSigninEmailPasswordScreenTitle,
      scrollPhysics: const NeverScrollableScrollPhysics(),
      // Stays above the keyboard so the form can be sent while typing.
      bottomActionKeyboard: BottomActionKeyboard.lift,
      bottomActionHeight: DesignSpec.buttonHeightLg + DesignSpec.space16 + DesignSpec.buttonHeightMd,
      bottomAction: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ProcessingActionButton(
            key: const Key('login_with_email_and_password_button'),
            state: state,
            label: AuthLocalizations.of(context).loginSigninEmailPasswordButtonText.toUpperCase(),
            haptic: PressHaptic.tap,
            onTap: () => _onSigninTap(context),
          ),
          Gap.medium(),
          AppButton.medium(
            text: AuthLocalizations.of(context).loginCreateAccountButtonText,
            onTap: () => _onSignupTap(context),
          ),
        ],
      ),
      slivers: [
        SliverFillRemaining(
          child: SafeArea(
            top: false,
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(DesignSpec.screenPadding),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  LoginWithEmailAndPasswordForm(
                    formStateKey: formStateKey,
                    onChanged: () => _onFormChanged(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
