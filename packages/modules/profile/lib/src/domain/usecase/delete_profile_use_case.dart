import 'package:core/core.dart';
import 'package:profile/src/domain/failure/auth_failure.dart';
import 'package:profile/src/domain/service/profile_auth_port.dart';

class DeleteProfileUseCase({
  required final ProfileAuthPort authPort,
}) with LoggerMixin {

  /// Deletes the signed-in user's account; 
  /// the `auth-onuserdeleted` cloud function removes their data,
  /// confirming their identity first when [reauthenticateWith] is set.
  Future<Result<void, AuthFailure>> execute({ReauthProvider? reauthenticateWith}) async {
    logger.t('Attempting to delete user account');
    if (await authPort.getAuthenticatedUserId() == null) {
      logger.t('User is not authenticated. Cannot delete profile.');
      return const Err(NotSignedIn());
    }

    if (reauthenticateWith != null) {
      final reauthentication = await authPort.reauthenticate(reauthenticateWith);
      if (reauthentication case Err()) return reauthentication;
    }

    final deletion = await authPort.deleteUser();
    logger.t('User account deletion finished: $deletion');
    return deletion;
  }
  
}
