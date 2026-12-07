import 'dart:async';

import 'package:core/core.dart';
import 'package:firebase_provider/firebase_provider.dart';
import 'package:profile/src/data/datasource/profile_firestore_codec.dart';
import 'package:profile/src/domain/entity/profile_entity.dart';
import 'package:profile/src/domain/entity/profile_stats_report_entity.dart';
import 'package:profile/src/domain/entity/session_stats_change_entity.dart';
import 'package:profile/src/domain/repository/session_stats_change_repository.dart';

/// Writes the profile and the change record in one batch straight on Firestore,
/// because the CRUD data providers don't support multi-document writes.
class FirebaseSessionStatsChangeRepository implements SessionStatsChangeRepository {
  final FirebaseFirestore fireStore;
  final CrashlyticsService crashlyticsService;
  final DateTime Function() _now;

  FirebaseSessionStatsChangeRepository({
    required this.fireStore,
    required this.crashlyticsService,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  static const _cacheOnly = GetOptions(source: Source.cache);

  DocumentReference<ProfileEntity> _profileRef(String profileId) => fireStore
      .collection('profiles')
      .withConverter<ProfileEntity>(
        fromFirestore: profileFromFirestore,
        toFirestore: profileToFirestore,
      )
      .doc(profileId);

  DocumentReference<Map<String, dynamic>> _statsChangeRecordRef(String profileId, String sessionId) =>
      fireStore.collection('profiles').doc(profileId).collection('sessionStatsChanges').doc(sessionId);

  @override
  Future<SessionStatsChangeEntity?> applySession(
    String profileId,
    String sessionId,
    ProfileEntity? Function(ProfileEntity original) apply,
  ) async {
    final recordRef = _statsChangeRecordRef(profileId, sessionId);

    // A document missing from the cache makes the cache read fail; the
    // security rules still reject a duplicate record on the server.
    final recordExists = await recordRef
        .get(_cacheOnly)
        .then((snapshot) => snapshot.exists)
        .catchError((Object _) => false);
    if (recordExists) return null;

    final profileSnapshot = await _profileRef(profileId).get(_cacheOnly);
    final original = profileSnapshot.data();
    if (original == null) {
      throw DocumentNotFoundException(
        message: 'Profile $profileId not found in cache',
      );
    }

    final updated = apply(original);
    if (updated == null) return null;
    final change = SessionStatsChangeEntity(
      sessionId: sessionId,
      before: original.statsReport,
      after: updated.statsReport,
      appliedAt: _now(),
    );

    final batch = fireStore.batch();
    // update(), like FirebaseProfileDataProvider, keeps fields unknown to the entity.
    batch.update(_profileRef(profileId), profileToFirestore(updated, null));
    batch.set(recordRef, {
      'before': change.before.toJson(),
      'after': change.after.toJson(),
      'appliedAt': Timestamp.fromDate(change.appliedAt),
    });
    // Not awaited: offline the commit completes only on server confirmation.
    unawaited(
      batch.commit().catchError((Object error, StackTrace stackTrace) {
        crashlyticsService.recordError(
          exception: error,
          stackTrace: stackTrace,
          reason: 'Session stats change batch was rejected',
        );
      }),
    );
    return change;
  }

  @override
  Stream<SessionStatsChangeEntity?> watch(String profileId, String sessionId) =>
      _statsChangeRecordRef(profileId, sessionId).snapshots().map((snapshot) {
        final data = snapshot.data();
        if (!snapshot.exists || data == null) return null;
        return SessionStatsChangeEntity(
          sessionId: sessionId,
          before: ProfileStatsReportEntity.fromJson(Map<String, Object?>.from(data['before'] as Map)),
          after: ProfileStatsReportEntity.fromJson(Map<String, Object?>.from(data['after'] as Map)),
          appliedAt: (data['appliedAt'] as Timestamp).toDate(),
        );
      });
}
