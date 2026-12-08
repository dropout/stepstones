import 'package:firebase_provider/firebase_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:social/src/data/datasource/firebase_presence_data_provider.dart';
import 'package:social/src/domain/entity/presence_entity.dart';
import 'package:social/src/domain/entity/social_profile_entity.dart';

void main() {
  final startedAt = DateTime(2026, 12, 4, 8);
  final presence = PresenceEntity(
    id: 'user-1',
    profile: const SocialProfileEntity(id: 'user-1', firstName: 'Ada', lastName: 'Lovelace', photoBlurhash: null),
    startedAt: startedAt,
    expireAt: DateTime(2026, 12, 5, 8),
  );

  test('toFirestoreData stores expireAt as a Firestore Timestamp', () {
    final data = FirebasePresenceDataProvider.toFirestoreData(presence);

    expect(data['startedAt'], startedAt.millisecondsSinceEpoch);
    expect(data['expireAt'], Timestamp.fromDate(presence.expireAt));
  });

  test('toFirestoreData drops sub-millisecond precision from expireAt', () {
    final preciseStart = DateTime(2026, 12, 4, 8, 0, 0, 123, 456);
    final data = FirebasePresenceDataProvider.toFirestoreData(
      presence.copyWith(
        startedAt: preciseStart,
        expireAt: preciseStart.add(const Duration(hours: 24)),
      ),
    );

    final expireAt = data['expireAt'] as Timestamp;
    expect(
      expireAt.millisecondsSinceEpoch - (data['startedAt'] as int),
      const Duration(hours: 24).inMilliseconds,
    );
    expect(expireAt.nanoseconds % 1000000, 0);
  });

  test('fromFirestoreData reads back what toFirestoreData wrote', () {
    final data = FirebasePresenceDataProvider.toFirestoreData(presence);

    expect(FirebasePresenceDataProvider.fromFirestoreData(data), presence);
  });
}
