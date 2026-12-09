import 'package:auth/auth.dart';
import 'package:support/src/domain/port/support_auth_port.dart';

class DefaultSupportAuthPort implements SupportAuthPort {
  /// Session changes, to link store purchases to the signed-in account.
  final AuthPublicApi authApi;

  const DefaultSupportAuthPort({required this.authApi});

  @override
  Stream<String?> get signedInUserIdStream =>
      authApi.authSessionStream.map((session) => session.isAuthenticated ? session.userId : null);
}
