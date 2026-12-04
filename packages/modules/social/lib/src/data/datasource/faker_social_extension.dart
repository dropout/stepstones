import 'package:faker/faker.dart';

import 'package:social/src/domain/entity/presence_entity.dart';
import 'package:social/src/domain/entity/social_profile_entity.dart';

extension FakerSocialExtension on Faker {
  PresenceEntity createPresenceEntity() {
    final startedAt = faker.date.dateTime();
    return PresenceEntity(
      id: faker.guid.guid(),
      startedAt: startedAt,
      expireAt: startedAt.add(const Duration(hours: 24)),
      profile: SocialProfileEntity(
        id: faker.guid.guid(),
        firstName: faker.person.firstName(),
        lastName: faker.person.lastName(),
        photoBlurhash: null,        
      ),

    );
  }
}