import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:session/src/domain/repository/session_repository.dart';
import 'package:session/src/domain/port/session_app_port.dart';
import 'package:session/src/domain/usecase/record_completed_session_use_case.dart';
import 'package:session/src/presentation/viewmodel/session_completed/session_completed_cubit.dart';

import 'package:social/social.dart';


class MockProfilePublicApi 
  extends Mock 
  implements ProfilePublicApi;

class MockPresenceCubit 
  extends MockCubit<PresenceState>    
  implements PresenceCubit;

class MockRecordCompletedSessionUseCase
  extends Mock
  implements RecordCompletedSessionUseCase;

class MockMindfulMinutesService 
  extends Mock 
  implements MindfulMinutesService;

class MockSessionCompletedCubit 
  extends MockCubit<SessionCompletedState>
  implements SessionCompletedCubit;

class MockSessionAppPort 
  extends Mock 
  implements SessionAppPort;

class MockProfileCubit 
  extends MockCubit<ProfileState> 
  implements ProfileCubit;

class MockHomeNavigator 
  extends Mock 
  implements HomeNavigator;

class MockSessionRepostiory 
  extends Mock 
  implements SessionRepository;

class MockLocationPromptCubit 
  extends MockCubit<LocationPromptState>
  implements LocationPromptCubit;
