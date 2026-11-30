import 'package:auth/src/data/datasource/auth/auth_data_provider.dart';
import 'package:auth/src/data/mappers.dart';
import 'package:auth/src/domain/entity/user_entity.dart';
import 'package:auth/src/domain/enum/signin_auth_provider_type.dart';
import 'package:auth/src/data/datasource/auth/model/signin_result.dart';
import 'package:auth/src/domain/repository/auth_repository.dart';
import 'package:core/core.dart';

/// Default implementation of [AuthRepository]
/// Uses [AuthDataProvider] to perform authentication operations
class DefaultAuthRepository with LoggerMixin implements AuthRepository {
  /// Data provider for authentication operations
  final AuthDataProvider authDataProvider;

  /// Flag to indicate if a sign-in operation is in progress
  bool _isSigningIn = false;

  /// Constructs a [DefaultAuthRepository] with the given data providers.
  DefaultAuthRepository({required this.authDataProvider});

  /// Guards auth state change streams to prevent emitting values
  /// during sign-in process
  @override
  Stream<UserEntity?> get authStateChange => authDataProvider.authStateChange
    .where((_) => (_isSigningIn == false))
    .map((authUser) => authUser?.toDomain());

  /// Guards user change stream to prevent emitting values
  /// during sign-in process
  @override
  Stream<UserEntity?> get userChange => authDataProvider.userChange
    .where((_) => (_isSigningIn == false))
    .map((authUser) => authUser?.toDomain());

  /// Gets the current user from the data provider
  @override
  UserEntity? get user =>
      authDataProvider.user?.toDomain();

  /// Performs sign-in using the specified method and credentials.
  @override
  Future<({UserEntity user, bool isFirstSignin})> signInWithAuthProvider(
    SigninAuthProviderType signinMethodType) async {
    // Insert profile creation in the guarded block if cannot use Google Cloud Identity Provider blocking function
    final SigninResult signinResult = await _guardSignIn(
      () => authDataProvider.signInWithAuthProvider(signinMethodType.toData()),
    );
    return (
      user: signinResult.user.toDomain(),
      isFirstSignin: signinResult.isFirstSignIn,
    );
  }

  /// Confirms the signed-in user's identity; no sign-in guard since the user does not change.
  @override
  Future<void> reauthenticateWithAuthProvider(SigninAuthProviderType signinMethodType) =>
      authDataProvider.reauthenticateWithAuthProvider(signinMethodType.toData());

  @override
  Future<UserEntity> signupWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = await _guardSignIn(
      () => authDataProvider.signUpWithEmailAndPassword(
        email: email,
        password: password,
      ),
    );
    return user.toDomain();
  }


  @override
  Future<UserEntity> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = await _guardSignIn(
      () => authDataProvider.signInWithEmailAndPassword(
        email: email, 
        password: password,
      ),
    );
    return user.toDomain();
  }

  /// Signs out the current user
  @override
  Future<void> signOut() =>
    authDataProvider.signOut();

  /// Deletes the current user
  @override
  Future<void> deleteUser() =>
    authDataProvider.deleteUser();

  /// Resets the flag even when [action] fails, otherwise the guarded streams would end on their next event.
  Future<T> _guardSignIn<T>(Future<T> Function() action) async {
    _isSigningIn = true;
    try {
      return await action();
    } finally {
      _isSigningIn = false;
    }
  }
}
