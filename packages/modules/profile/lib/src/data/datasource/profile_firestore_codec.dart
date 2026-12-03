import 'package:core/core.dart';
import 'package:firebase_provider/firebase_provider.dart';
import 'package:profile/src/domain/entity/profile_entity.dart';

/// Single Firestore mapping of the profile document, shared by every writer of `profiles/{id}`.
ProfileEntity profileFromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot, Object? _) =>
    fromFireStore(snapshot, ProfileEntity.fromJson);

Map<String, dynamic> profileToFirestore(ProfileEntity profile, SetOptions? _) => profile.toFireStore();
