import 'dart:async';

import 'package:profile/src/domain/entity/profile_entity.dart';
import 'package:profile/src/domain/entity/profile_session_entity.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';
import 'package:profile/src/domain/repository/session_stats_change_repository.dart';
import 'package:profile/src/domain/service/profile_stats_updater_service.dart';
import 'package:profile/src/domain/service/stats_audit_service.dart';

/// Applies a completed session to the profile stats once per session.
/// Returns the stats change, or null when the session was already applied
/// or the profile has statistics turned off (then nothing is recorded).
class ApplySessionToProfileUseCase({
  required final SessionStatsChangeRepository sessionStatsChangeRepository,
  required final ProfileStatsReportUpdaterService profileStatsReportUpdaterService,
  final StatsAuditService? statsAuditService,
}) {
  Future<SessionStatsChangeEntity?> execute(
    String profileId,
    ProfileSessionEntity session,
  ) async {
    ProfileEntity? original;
    ProfileEntity? updated;
    final statsChange = await sessionStatsChangeRepository.applySession(
      profileId,
      session.id,
      (profile) {
        if (!profile.settings.statsEnabled) return null;
        original = profile;
        return updated = profileStatsReportUpdaterService.updateProfileStatsWithSession(
          profile,
          session,
        );
      },
    );
    if (statsChange != null && original != null && updated != null) {
      unawaited(
        statsAuditService?.recordSession(
          original: original!,
          updated: updated!,
          sessionStart: session.startTime,
          usedCache: true,
        ),
      );
    }
    return statsChange;
  }
}
