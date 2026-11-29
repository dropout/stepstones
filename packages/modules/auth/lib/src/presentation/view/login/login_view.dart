import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:core/core.dart';
import 'package:auth/src/presentation/view/login/login_signed_in_view.dart';
import 'package:auth/src/presentation/view/login/login_signed_out_view.dart';


class const LoginView({
  required final AuthState authState,
  super.key,
}) extends StatelessWidget {

  @override
  Widget build(BuildContext context) =>
    switch (authState) {
      AuthStateErrorOccured() => AppErrorDisplay(
        onButtonTap: () =>
          context.read<AuthStateCubit>().dismissSigninError(),
      ),
      AuthStateSigningIn() => AppLoadingDisplay(),
      AuthStateSignedIn(userId: final userId) => LoginSignedInView(
        profileId: userId,
      ),
      _ => LoginSignedOutView(),
    };

}
