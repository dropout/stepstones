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

class const SessionCompletedScreen({
  required final Session session, 
  super.key
}) extends StatelessWidget {
  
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
      create: (context) =>
          GetIt.I.get<SessionCompletedCubit>()
            ..watchProgress(profileId, session.id),
      builder: (context, completedState) {
        final statsChange = switch (completedState) {
          SessionCompletedProgressState(:final change) => change,
          _ => null,
        };
        return BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, profileState) {
            return switch (profileState) {
              ProfileLoadedState(:final profile) => SignedInCompletedView(
                profile: profile,
                session: session,
                statsChange: statsChange,
                showStatsOnFinishScreen: profile.settings.showStats,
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
}

class const CompletedScreenBottomArea({super.key}) extends StatelessWidget {
  void _onOkayButtonPressed(BuildContext context) {
    context.services.homeNavigator.navigateToHome(type: .go, gradientTransition: true);
    context.hapticsTap();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          // can grab scrollable area underneath
          IgnorePointer(
            child: Container(
              height: 160,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.8],
                  colors: [Colors.transparent, Colors.black],
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(bottom: DesignSpec.space24),
              child: AppButton.large(
                key: const Key('session_completed_screen_okay_button'),
                onTap: () => _onOkayButtonPressed(context),
                text: context.coreL10n.close.toUpperCase(),
                bColor: Colors.white,
                fColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
