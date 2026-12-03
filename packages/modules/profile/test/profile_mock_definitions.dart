import 'package:auth/auth.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:profile/src/data/datasource/profile_data_provider.dart';
import 'package:profile/src/domain/repository/profile_repository.dart';
import 'package:profile/src/domain/port/profile_auth_port.dart';
import 'package:profile/src/domain/repository/session_stats_change_repository.dart';
import 'package:profile/src/domain/repository/stats_audit_repository.dart';
import 'package:profile/src/domain/service/profile_stats_updater_service.dart';
import 'package:profile/src/domain/service/stats_audit_service.dart';
import 'package:profile/src/domain/usecase/apply_session_to_profile_use_case.dart';
import 'package:profile/src/domain/usecase/load_profile_stream_use_case.dart';
import 'package:profile/src/domain/usecase/load_profile_use_case.dart';
import 'package:profile/src/domain/usecase/delete_profile_use_case.dart';
import 'package:profile/src/domain/usecase/update_profile_settings_use_case.dart';
import 'package:profile/src/domain/usecase/update_profile_use_case.dart';
import 'package:profile/src/presentation/viewmodel/profile_edit_cubit.dart';
import 'package:profile/src/presentation/viewmodel/profile_image_picker_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile/src/public/viewmodel/profile_cubit.dart';

class MockAuthNavigator extends Mock implements AuthNavigator;
class MockProfileNavigator extends Mock implements ProfileNavigator;

class MockProfileCubit extends MockCubit<ProfileState> implements ProfileCubit {}

class MockProfileEditCubit extends MockCubit<ProfileEditState> implements ProfileEditCubit {}

class MockProfileImagePickerCubit extends MockCubit<ProfileImagePickerState> implements ProfileImagePickerCubit {
  /// A picker cubit fixed to [state] that never loads the real detector.
  static MockProfileImagePickerCubit withState(ProfileImagePickerState state) {
    final cubit = MockProfileImagePickerCubit();
    when(() => cubit.state).thenReturn(state);
    when(() => cubit.initialize()).thenAnswer((_) async {});
    return cubit;
  }
}

class MockProfileStatsUpdater extends Mock implements ProfileStatsReportUpdaterService;

class MockLoadProfileUseCase extends Mock implements LoadProfileUseCase;

class MockDeleteProfileUseCase extends Mock implements DeleteProfileUseCase;

class MockUpdateProfileUseCase extends Mock implements UpdateProfileUseCase;

class MockUpdateProfileSettingsUseCase extends Mock implements UpdateProfileSettingsUseCase;

class MockProfileRepository extends Mock implements ProfileRepository;

class MockProfileDataProvider extends Mock implements ProfileDataProvider;

class MockAuthPublicApi extends Mock implements AuthPublicApi;

class MockProfileAuthPort extends Mock implements ProfileAuthPort;

class MockSessionStatsChangeRepository extends Mock implements SessionStatsChangeRepository;

class MockStatsAuditService extends Mock implements StatsAuditService;

class MockApplySessionToProfileUseCase extends Mock implements ApplySessionToProfileUseCase;

class MockLoadProfileStreamUseCase extends Mock implements LoadProfileStreamUseCase {}

class MockStatsAuditRepository extends Mock implements StatsAuditRepository {}