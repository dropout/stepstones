import 'dart:async';

import 'package:auth/src/data/datasource/auth/auth_data_provider.dart';
import 'package:auth/src/data/datasource/auth/model/auth_user.dart';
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

  /// Number of sign-in operations in progress; auth events are held back while it is above zero.
  int _activeSignIns = 0;

  /// Fires when the last running sign-in operation settles, successfully or not.
  final StreamController<void> _signInSettled = StreamController<void>.broadcast();

  /// Constructs a [DefaultAuthRepository] with the given data providers.
  DefaultAuthRepository({required this.authDataProvider});

  /// Auth state changes, with events dropped during sign-in and the current user
  /// re-emitted once it settles; repeated events for the same uid are skipped.
  @override
  Stream<UserEntity?> get authStateChange =>
      _guarded(authDataProvider.authStateChange).distinct((previous, next) => previous?.uid == next?.uid);

  /// User changes, guarded like [authStateChange]; identical consecutive users are skipped.
  @override
  Stream<UserEntity?> get userChange => _guarded(authDataProvider.userChange).distinct();

  /// Gets the current user from the data provider
  @override
  UserEntity? get user => authDataProvider.user?.toDomain();

  /// Performs sign-in using the specified method and credentials.
  @override
  Future<({UserEntity user, bool isFirstSignin})> signInWithAuthProvider(
    SigninAuthProviderType signinMethodType,
  ) async {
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
  Future<void> signOut() => authDataProvider.signOut();

  /// Deletes the current user
  @override
  Future<void> deleteUser() => authDataProvider.deleteUser();

  /// Releases the guard even when [action] fails, otherwise the guarded streams would stay silent.
  Future<T> _guardSignIn<T>(Future<T> Function() action) async {
    _activeSignIns++;
    try {
      return await action();
    } finally {
      _activeSignIns--;
      if (_activeSignIns == 0) {
        _signInSettled.add(null);
      }
    }
  }

  /// Drops [source] events during sign-in, since Firebase reports the new user before the
  /// sign-in call returns, and emits the then-current user once the sign-in settles.
  Stream<UserEntity?> _guarded(Stream<AuthUser?> source) {
    StreamSubscription<AuthUser?>? sourceSub;
    StreamSubscription<void>? settledSub;
    late final StreamController<UserEntity?> controller;
    controller = StreamController<UserEntity?>(
      onListen: () {
        sourceSub = source
            .where((_) => _activeSignIns == 0)
            .listen(
              (authUser) => controller.add(authUser?.toDomain()),
              onError: controller.addError,
              onDone: controller.close,
            );
        settledSub = _signInSettled.stream.listen(
          (_) => controller.add(authDataProvider.user?.toDomain()),
        );
      },
      onPause: () {
        sourceSub?.pause();
        settledSub?.pause();
      },
      onResume: () {
        sourceSub?.resume();
        settledSub?.resume();
      },
      onCancel: () async {
        await settledSub?.cancel();
        await sourceSub?.cancel();
      },
    );
    return controller.stream;
  }
}
