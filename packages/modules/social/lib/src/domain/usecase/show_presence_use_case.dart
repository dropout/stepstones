import 'package:core/core.dart';
import 'package:social/src/domain/entity/presence_entity.dart';
import 'package:social/src/domain/entity/social_profile_entity.dart';
import 'package:social/src/domain/port/social_app_port.dart';
import 'package:social/src/domain/repository/presence_repository.dart';

/// Will create a presence record for the given data.
/// This is used to show the presence of a user in the app,
/// e.g. when they are practicing.
class ShowPresenceUseCase {
  static const defaultRetention = Duration(hours: 24);

  /// Firestore rules accept only an expireAt within this range of startedAt.
  static const minRetention = Duration(hours: 3);
  static const maxRetention = Duration(hours: 24);

  final PresenceRepository presenceRepository;
  final SocialAppPort socialAppPort;

  ShowPresenceUseCase({
    required this.presenceRepository,
    required this.socialAppPort,
  });

  Future<Duration> getRetention() async {
    final configured = await socialAppPort.getPresenceRetention() ?? defaultRetention;
    if (configured < minRetention) return minRetention;
    if (configured > maxRetention) return maxRetention;
    return configured;
  }

  Future<void> execute({
    required String profileId,
    required String firstName,
    required String lastName,
    String? photoBlurhash,
    Location? location,
    required DateTime startedAt,
  }) async {
    final retention = await getRetention();
    await presenceRepository.create(
      PresenceEntity(
        id: profileId,
        profile: SocialProfileEntity(
          id: profileId,
          firstName: firstName,
          lastName: lastName,
          photoBlurhash: photoBlurhash,
          location: location,
        ),
        startedAt: startedAt,
        expireAt: startedAt.add(retention),
        location: location,
      ),
    );
  }
}
