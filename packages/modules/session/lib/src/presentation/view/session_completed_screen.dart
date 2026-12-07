import 'package:profile/profile.dart';

import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:session/src/presentation/viewmodel/session_completed/session_completed_cubit.dart';
import 'package:session/src/public/model/session.dart';
import 'package:session/src/public/view/session_result.dart';
import 'package:session/src/public/view/signed_in_completed_view.dart';
import 'package:session/src/public/view/signed_out_completed_view.dart';

class const SessionCompletedScreen({required final Session session, super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          SignedIn(
            yes: (_, profileId) => buildSignedIn(context, profileId),
            no: SignedOutCompletedView(session: session),
          ),
          CompletedScreenBottomArea(),
        ],
      ),
    );
  }

  Widget buildSignedIn(BuildContext context, String profileId) {
    return SmartBlocProvider<SessionCompletedCubit, SessionCompletedState>(
      key: ValueKey(session.id),
      create: (context) {
        final cubit = GetIt.I.get<SessionCompletedCubit>();
        // Starts before the profile loads so stats appear quickly; cancelled below if they're off.
        if (!_statsDisabled(context.read<ProfileCubit>().state)) {
          cubit.watchProgress(profileId, session.id);
        }
        return cubit;
      },
      builder: (context, completedState) {
        final statsChange = switch (completedState) {
          SessionCompletedProgressState(:final change) => change,
          _ => null,
        };
        return BlocConsumer<ProfileCubit, ProfileState>(
          listenWhen: (_, profileState) => _statsDisabled(profileState),
          listener: (context, _) => context.read<SessionCompletedCubit>().cancel(),
          builder: (context, profileState) {
            return switch (profileState) {
              ProfileLoadedState(:final profile) => SignedInCompletedView(
                profile: profile,
                session: session,
                statsChange: statsChange,
                statsEnabled: profile.settings.statsEnabled,
                usePresenceFeature: profile.settings.usePresenceFeature,
              ),
              // The result needs no profile, so it shows while the profile loads or fails.
              _ => SizedBox.expand(
                child: Center(child: SessionResult(session: session)),
              ),
            };
          },
        );
      },
    );
  }

  /// Profile records no stats change for this session, so there is nothing to wait for.
  static bool _statsDisabled(ProfileState state) => state is ProfileLoadedState && !state.profile.settings.statsEnabled;
}

class const CompletedScreenBottomArea({super.key}) extends StatelessWidget {
  void _onOkayButtonPressed(BuildContext context) {
    context.services.homeNavigator.navigateToHome(type: .go, gradientTransition: true);
  }

  @override
  Widget build(BuildContext context) {
    return BottomAction(
      scrimColor: Colors.black,
      child: AppButton.large(
        key: const Key('session_completed_screen_okay_button'),
        onTap: () => _onOkayButtonPressed(context),
        text: context.coreL10n.close.toUpperCase(),
        bColor: Colors.white,
        fColor: Colors.black,
      ),
    );
  }
}
