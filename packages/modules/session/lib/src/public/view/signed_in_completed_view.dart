import 'package:material_ui/material_ui.dart';

import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:social/social.dart';

import 'package:session/src/public/model/session.dart';
import 'package:session/src/public/view/session_result.dart';


class const SignedInCompletedView({
  required final Profile profile,
  required final Session session,
  /// Null until profile has recorded the session's stats change.
  final SessionStatsChange? statsChange,
  final bool showStatsOnFinishScreen = true,
  final bool usePresenceFeature = true,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final change = showStatsOnFinishScreen ? statsChange : null;
    if (usePresenceFeature == false && change == null) {
      return SizedBox.expand(
        child: Center(
          child: SessionResult(
            session: session,
            profile: profile,
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: DesignSpec.breakpointSm,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSpec.space16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Gap.xl(),
                  SessionResult(
                    session: session,
                    profile: profile,
                  ),
                  Gap.xxl(),
                  if (change != null) ...[
                    MilestoneProgressView(
                      statsReport: change.after,
                      showAnimation: change.after.consecutiveDaysProgressCheck(
                        change.before,
                      ),
                      textColor: Colors.white,
                    ),
                    Gap.large(),
                    ProgressSummary(
                      before: change.before,
                      after: change.after,
                    ),
                  ],
                  if (usePresenceFeature) Gap.xxl(),
                  if (usePresenceFeature)
                    PresenceArea.withCubit(
                      profileId: profile.id,
                      onCubitCreated: (cubit) {
                        cubit.loadPresenceData(
                          ownProfileId: profile.id,
                          limit: 18,
                          windowSize: const Duration(minutes: 120),
                        );
                      },
                      builder: (context, state, area) {
                        final hasPresence = switch (state) {
                          PresenceLoadedState(:final presenceList) ||
                          PresenceLoadingMoreState(
                            :final presenceList,
                          ) => presenceList.isNotEmpty,
                          _ => false,
                        };
                        return Column(
                          children: [
                            if (hasPresence)
                              LocationPromptCard(
                                profile: profile,
                              ),
                            area,
                          ],
                        );
                      },
                    ),
                  SizedBox(
                    // as per size of bottom area gradient - safearea bottom
                    // see [session_completed_screen.dart]
                    height: 140,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
