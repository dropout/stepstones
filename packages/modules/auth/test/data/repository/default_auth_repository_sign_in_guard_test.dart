import 'dart:async';

import 'package:auth/src/data/datasource/auth/auth_data_provider.dart';
import 'package:auth/src/data/datasource/auth/enum/auth_provider_type.dart';
import 'package:auth/src/data/datasource/auth/model/auth_user.dart';
import 'package:auth/src/data/repository/default_auth_repository.dart';
import 'package:auth/src/domain/entity/user_entity.dart';
import 'package:auth/src/domain/enum/signin_auth_provider_type.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthDataProvider extends Mock implements AuthDataProvider {}

void main() {
  late _MockAuthDataProvider dataProvider;
  late StreamController<AuthUser?> authStates;
  late DefaultAuthRepository repository;

  setUpAll(() => registerFallbackValue(AuthProviderType.google));

  setUp(() {
    dataProvider = _MockAuthDataProvider();
    authStates = StreamController<AuthUser?>.broadcast();
    when(() => dataProvider.authStateChange).thenAnswer((_) => authStates.stream);
    repository = DefaultAuthRepository(authDataProvider: dataProvider);
  });

  tearDown(() => authStates.close());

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
        () => dataProvider.signInWithEmailAndPassword(email: any(named: 'email'), password: any(named: 'password')),
      ).thenThrow(failure);
      when(
        () => dataProvider.signUpWithEmailAndPassword(email: any(named: 'email'), password: any(named: 'password')),
      ).thenThrow(failure);

      await expectLater(signIn(repository), throwsA(same(failure)));

      final emitted = <UserEntity?>[];
      final subscription = repository.authStateChange.listen(emitted.add);
      authStates
        ..add(null)
        ..add(null);
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted, [null, null]);
    });
  }
}
