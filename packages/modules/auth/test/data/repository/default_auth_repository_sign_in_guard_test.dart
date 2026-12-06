import 'dart:async';

import 'package:auth/src/data/datasource/auth/auth_data_provider.dart';
import 'package:auth/src/data/datasource/auth/enum/auth_provider_type.dart';
import 'package:auth/src/data/datasource/auth/model/auth_user.dart';
import 'package:auth/src/data/datasource/auth/model/auth_user_meta_data.dart';
import 'package:auth/src/data/datasource/auth/model/signin_result.dart';
import 'package:auth/src/data/repository/default_auth_repository.dart';
import 'package:auth/src/domain/entity/user_entity.dart';
import 'package:auth/src/domain/enum/signin_auth_provider_type.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthDataProvider extends Mock implements AuthDataProvider {}

AuthUser _authUser(String uid, {String? displayName}) =>
    AuthUser(uid: uid, metaData: AuthUserMetaData(), displayName: displayName);

void main() {
  late _MockAuthDataProvider dataProvider;
  late StreamController<AuthUser?> authStates;
  late StreamController<AuthUser?> userChanges;
  late DefaultAuthRepository repository;
  AuthUser? currentUser;

  setUpAll(() => registerFallbackValue(AuthProviderType.google));

  setUp(() {
    currentUser = null;
    dataProvider = _MockAuthDataProvider();
    authStates = StreamController<AuthUser?>.broadcast();
    userChanges = StreamController<AuthUser?>.broadcast();
    when(() => dataProvider.authStateChange).thenAnswer((_) => authStates.stream);
    when(() => dataProvider.userChange).thenAnswer((_) => userChanges.stream);
    when(() => dataProvider.user).thenAnswer((_) => currentUser);
    repository = DefaultAuthRepository(authDataProvider: dataProvider);
  });

  tearDown(() async {
    await authStates.close();
    await userChanges.close();
  });

  /// Mimics Firebase: the new user is reported on the stream before the sign-in call returns.
  void stubProviderSignInEmittingDuringCall(AuthUser user) {
    when(() => dataProvider.signInWithAuthProvider(any())).thenAnswer((_) async {
      currentUser = user;
      authStates.add(user);
      userChanges.add(user);
      await pumpEventQueue();
      return SigninResult(user: user, isFirstSignIn: false);
    });
  }

  Future<List<String?>> collectUids(Stream<UserEntity?> stream, Future<void> Function() body) async {
    final emitted = <String?>[];
    final subscription = stream.listen((user) => emitted.add(user?.uid));
    await body();
    await pumpEventQueue();
    await subscription.cancel();
    return emitted;
  }

  final failedSignIns = <String, Future<Object?> Function(DefaultAuthRepository)>{
    'provider sign-in': (repo) => repo.signInWithAuthProvider(SigninAuthProviderType.google),
    'email sign-in': (repo) => repo.signInWithEmailAndPassword(email: 'user@example.com', password: 'secret'),
    'email sign-up': (repo) => repo.signupWithEmailAndPassword(email: 'user@example.com', password: 'secret'),
  };

  for (final MapEntry(key: name, value: signIn) in failedSignIns.entries) {
    test('keeps emitting auth state changes after a failed $name', () async {
      final failure = Exception('failed');
      when(() => dataProvider.signInWithAuthProvider(any())).thenThrow(failure);
      when(
        () => dataProvider.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(failure);
      when(
        () => dataProvider.signUpWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(failure);

      await expectLater(signIn(repository), throwsA(same(failure)));

      final emitted = await collectUids(repository.authStateChange, () async {
        authStates
          ..add(_authUser('uid'))
          ..add(null);
      });

      expect(emitted, ['uid', null]);
    });
  }

  test('emits the signed-in user once the sign-in settles when its event came during the sign-in', () async {
    stubProviderSignInEmittingDuringCall(_authUser('uid'));

    final emitted = await collectUids(repository.authStateChange, () async {
      authStates.add(null);
      await pumpEventQueue();
      await repository.signInWithAuthProvider(SigninAuthProviderType.google);
    });

    expect(emitted, [null, 'uid']);
  });

  test('emits the signed-in user only once when its event arrives after the sign-in settles', () async {
    when(() => dataProvider.signInWithAuthProvider(any())).thenAnswer((_) async {
      currentUser = _authUser('uid');
      return SigninResult(user: currentUser!, isFirstSignIn: false);
    });

    final emitted = await collectUids(repository.authStateChange, () async {
      authStates.add(null);
      await pumpEventQueue();
      await repository.signInWithAuthProvider(SigninAuthProviderType.google);
      await pumpEventQueue();
      authStates.add(_authUser('uid'));
    });

    expect(emitted, [null, 'uid']);
  });

  test('emits nothing new when a sign-in fails and the user did not change', () async {
    when(() => dataProvider.signInWithAuthProvider(any())).thenThrow(Exception('failed'));

    final emitted = await collectUids(repository.authStateChange, () async {
      authStates.add(null);
      await pumpEventQueue();
      await expectLater(repository.signInWithAuthProvider(SigninAuthProviderType.google), throwsException);
    });

    expect(emitted, [null]);
  });

  test('propagates signing out and signing back in', () async {
    stubProviderSignInEmittingDuringCall(_authUser('uid'));

    final emitted = await collectUids(repository.authStateChange, () async {
      authStates.add(_authUser('uid'));
      await pumpEventQueue();
      currentUser = null;
      authStates.add(null);
      await pumpEventQueue();
      await repository.signInWithAuthProvider(SigninAuthProviderType.google);
    });

    expect(emitted, ['uid', null, 'uid']);
  });

  test('user changes still pass profile updates of the same user', () async {
    final emitted = <String?>[];
    final subscription = repository.userChange.listen((user) => emitted.add(user?.displayName));
    userChanges
      ..add(_authUser('uid', displayName: 'Before'))
      ..add(_authUser('uid', displayName: 'Before'))
      ..add(_authUser('uid', displayName: 'After'));
    await pumpEventQueue();
    await subscription.cancel();

    expect(emitted, ['Before', 'After']);
  });

  test('user changes re-emit the signed-in user once the sign-in settles', () async {
    stubProviderSignInEmittingDuringCall(_authUser('uid'));

    final emitted = await collectUids(repository.userChange, () async {
      userChanges.add(null);
      await pumpEventQueue();
      await repository.signInWithAuthProvider(SigninAuthProviderType.google);
    });

    expect(emitted, [null, 'uid']);
  });
}
