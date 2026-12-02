import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:core/core.dart';
import 'package:profile/profile.dart';

class const ProfileButton({final double size = 96.0, final ImageProvider? profileImageProvider, super.key})
    extends StatelessWidget {
  void _signedOutTap(BuildContext context) {
    context.services.authNavigator.navigateToLogin(type: .go);
    context.hapticsTap();
  }

  void _signedInTap(BuildContext context, Profile profile) {
    if (profile.completed) {
      context.services.profileNavigator.navigateToProfile(profile.id);
    } else {
      context.services.profileNavigator.navigateToOnboarding(
        profile.id,
        intent: .completeProfile,
      );
    }
    context.hapticsTap();
  }

  @override
  Widget build(BuildContext context) {
    return SignedIn(
      yes: (context, profileId) => buildSignedIn(context, profileId),
      no: buildSignedOut(context),
    );
  }

  Widget buildSignedOut(BuildContext context) {
    return PressScale(
      child: Stack(
        children: <Widget>[
          DecoratedBox(
            position: DecorationPosition.background,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black,
            ),
            child: SizedBox.square(
              dimension: size,
              child: Center(
                child: Icon(
                  key: const Key('profile_button_signed_out_icon'),
                  Icons.person_rounded,
                  size: 32.0,
                  color: AppColors.backgroundPaperLight,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Material(
              shape: const CircleBorder(),
              color: Colors.transparent,
              child: InkWell(
                key: const Key('profile_button_signed_out_ink_well'),
                customBorder: const CircleBorder(),
                onTap: () => _signedOutTap(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSignedIn(BuildContext context, String userId) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (BuildContext context, ProfileState state) {
        switch (state) {
          case ProfileStateInitial() || ProfileLoadingState():
            return buildProfileLoading(context);
          case ProfileErrorState():
            return buildProfileError(context, userId);
          case ProfileLoadedState():
            return buildProfileLoaded(context, state.profile);
        }
      },
    );
  }

  Widget buildProfileLoading(BuildContext context) {
    return DecoratedBox(
      position: DecorationPosition.background,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black,
      ),
      child: SizedBox.square(
        dimension: size,
        child: Center(child: AppLoadingIndicator(size: size)),
      ),
    );
  }

  Widget buildProfileLoaded(BuildContext context, Profile profile) {
    return PressScale(
      child: Stack(
        children: <Widget>[
          DecoratedBox(
            position: .foreground,
            decoration: BoxDecoration(
              shape: .circle,
              border: Border.all(color: Colors.black, width: 3.0),
            ),
            child: ProfileImage(
              profileId: profile.id,
              profileName: profile.displayName,
              profilePhotoBlurhash: profile.photoBlurhash,
              size: size,
              imageProvider: profileImageProvider,
            ),
          ),
          Positioned.fill(
            child: Material(
              shape: const CircleBorder(),
              color: Colors.transparent,
              child: InkWell(
                key: const Key('profile_button_signed_in_ink_well'),
                customBorder: const CircleBorder(),
                onTap: () => _signedInTap(context, profile),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildProfileError(BuildContext context, String profileId) {
    return PressScale(
      child: GestureDetector(
        onTap: () {
          context.services.profileNavigator.navigateToProfile(
            profileId,
            type: .go,
          );
          context.hapticsTap();
        },
        child: Icon(
          key: Key('profile_button_error_icon'),
          Icons.warning_amber_rounded,
          size: 48.0,
          color: Colors.black,
        ),
      ),
    );
  }
}
