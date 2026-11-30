import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:profile/src/public/api/profile_public_api.dart';
import 'package:profile/src/public/model/profile.dart';

part 'profile_cubit.freezed.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const ProfileState._();

  const factory ProfileState.initial() = ProfileStateInitial;
  const factory ProfileState.loading() = ProfileLoadingState;
  const factory ProfileState.loaded({required Profile profile}) = ProfileLoadedState;
  const factory ProfileState.error() = ProfileErrorState;
}

class ProfileCubit extends Cubit<ProfileState> with LoggerMixin {
  final AuthPublicApi authPublicApi;
  final ProfilePublicApi profilePublicApi;
  final CrashlyticsService crashlyticsService;

  StreamSubscription<Profile>? _profileSubscription;
  StreamSubscription<AuthSession>? _userIdStreamSub;

  ProfileCubit({
    required this.authPublicApi,
    required this.profilePublicApi,
    required this.crashlyticsService,
  }) : super(const ProfileState.initial()) {
    _userIdStreamSub = authPublicApi.authSessionStream.listen((authSession) {
      _profileSubscription?.cancel();
      if (authSession.isAuthenticated) {
        emit(const ProfileState.loading());
        _createSubscription(authSession.userId!);
      } else {
        clearData();
      }
    });
  }

  Future<void> loadProfile(
    String profileId, {
    void Function(Profile)? onComplete,
    void Function(Object?, StackTrace)? onError,
  }) async {
    try {
      logger.t('Loading profile: $profileId');
      emit(const ProfileState.loading());
      final firstEmission = Completer<Profile>();
      _createSubscription(profileId, firstEmission: firstEmission);
      final result = await firstEmission.future;
      onComplete?.call(result);
      logger.t('Loaded profile: ${result.displayName}');
    } catch (exception, stackTrace) {
      emit(const ProfileErrorState());
      crashlyticsService.recordError(
        exception: exception,
        stackTrace: stackTrace,
        reason: 'Unable to load profile: $profileId',
      );
      onError?.call(exception, stackTrace);
    }
  }

  void clearData() {
    _profileSubscription?.cancel();
    _profileSubscription = null;
    emit(const ProfileState.initial());
    logger.t('Profile data cleared!');
  }

  void _createSubscription(
    String profileId, {
    Completer<Profile>? firstEmission,
  }) {
    _profileSubscription?.cancel();
    _profileSubscription = profilePublicApi
        .getProfileStream(profileId, filterCached: true)
        .listen(
          (profile) {
            _onProfileChanged(profile);
            if (firstEmission?.isCompleted == false) {
              firstEmission!.complete(profile);
            }
          },
          onDone: () {
            if (firstEmission?.isCompleted == false) {
              firstEmission!.completeError(
                StateError('Profile stream closed before emitting'),
              );
            }
          },
          onError: (error, stackTrace) {
            // Initial load failures are handled by loadProfile's catch.
            if (firstEmission?.isCompleted == false) {
              firstEmission!.completeError(error, stackTrace);
              return;
            }
            emit(const ProfileErrorState());
            crashlyticsService.recordError(
              exception: error,
              stackTrace: stackTrace,
              reason: 'Error in profile stream for profile: $profileId',
            );
          },
        );
  }

  void _onProfileChanged(Profile profile) {
    emit(ProfileState.loaded(profile: profile));
  }

  @override
  Future<void> close() {
    _profileSubscription?.cancel();
    _userIdStreamSub?.cancel();
    return super.close();
  }
}
