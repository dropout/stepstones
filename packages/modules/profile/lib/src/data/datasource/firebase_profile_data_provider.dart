import 'package:firebase_provider/firebase_provider.dart';
import 'package:profile/src/data/datasource/profile_data_provider.dart';
import 'package:profile/src/data/datasource/profile_firestore_codec.dart';

import 'package:core/core.dart';

import 'package:profile/src/domain/entity/profile_entity.dart';


class FirebaseProfileDataProvider
    extends FirebaseDataProvider<ProfileEntity>
    implements ProfileDataProvider {

  FirebaseProfileDataProvider(FirebaseFirestore fireStore) : super(
    fireStore.collection('profiles')
      .withConverter<ProfileEntity>(
        fromFirestore: profileFromFirestore,
        toFirestore: profileToFirestore,
      )
  );

  @override
  Future<List<ProfileEntity>> query({int limit = 20}) {
    return buildListFromQuery(_buildQuery(limit: limit));
  }

  @override
  Stream<List<ProfileEntity>> queryStream({int limit = 20}) {
    return buildStreamFromQuery(_buildQuery(limit: limit));
  }

  Query<ProfileEntity> _buildQuery({int limit = 20}) {
    return collectionRef.limit(limit);
  }

}
