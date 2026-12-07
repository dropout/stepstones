import 'package:profile/src/domain/entity/profile_entity.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';

/// Repository for managing session stats changes.
abstract interface class SessionStatsChangeRepository {
  /// Reads the profile and record from the local cache; returns null without
  /// writing when the record exists; otherwise saves `apply(original)` and the
  /// record in one batch; when `apply` returns null nothing is written and
  /// null is returned. Works offline.
  /// Note: completes when the batch is queued locally, not when the server confirms it.
  Future<SessionStatsChangeEntity?> applySession(
    String profileId,
    String sessionId,
    ProfileEntity? Function(ProfileEntity original) apply,
  );

  /// Emits null until the record for [sessionId] exists.
  Stream<SessionStatsChangeEntity?> watch(String profileId, String sessionId);
}
