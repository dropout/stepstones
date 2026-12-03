import 'package:profile/src/data/mapper/profile_mapper.dart';
import 'package:profile/src/data/mapper/session_stats_change_mapper.dart';
import 'package:profile/src/domain/repository/session_stats_change_repository.dart';
import 'package:profile/src/domain/usecase/load_profile_stream_use_case.dart';
import 'package:profile/src/domain/usecase/load_profile_use_case.dart';
import 'package:profile/src/public/api/profile_public_api.dart';
import 'package:profile/src/public/model/profile.dart';
import 'package:profile/src/public/model/session_stats_change.dart';


class DefaultProfilePublicApi implements ProfilePublicApi {

  final LoadProfileUseCase loadProfileUseCase;
  final LoadProfileStreamUseCase loadProfileStreamUseCase;
  final SessionStatsChangeRepository sessionStatsChangeRepository;

  DefaultProfilePublicApi({
    required this.loadProfileUseCase,
    required this.loadProfileStreamUseCase,
    required this.sessionStatsChangeRepository,
  });

  @override
  Future<Profile> getProfile(String profileId, {bool preferCache = false}) => 
    loadProfileUseCase.execute(profileId, preferCache: preferCache)
      .then((profileEntity) => profileEntity.toApi());

  @override
  Stream<Profile> getProfileStream(String profileId, {bool filterCached = false}) =>
    loadProfileStreamUseCase.execute(profileId, filterCached: filterCached)
      .map((profileEntity) => profileEntity.toApi());

  @override
  Stream<SessionStatsChange?> watchSessionStatsChange(String profileId, String sessionId) =>
    sessionStatsChangeRepository.watch(profileId, sessionId)
      .map((change) => change?.toApi());

}
