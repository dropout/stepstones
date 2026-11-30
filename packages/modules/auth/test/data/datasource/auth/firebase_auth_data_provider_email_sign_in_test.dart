import 'package:auth/src/data/datasource/auth/exception.dart';
import 'package:auth/src/data/datasource/auth/firebase_auth_data_provider.dart';
import 'package:firebase_provider/firebase_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockFirebaseAuth extends Mock implements FirebaseAuth {}

void main() {
  late _MockFirebaseAuth auth;
  late FirebaseAuthDataProvider provider;

  setUp(() {
    auth = _MockFirebaseAuth();
    provider = FirebaseAuthDataProvider(auth);
  });

  Future<void> signIn() => provider.signInWithEmailAndPassword(
    email: 'user@example.com', 
    password: 'secret',
  );

  void stubThrow(String code) => when(
    () => auth.signInWithEmailAndPassword(email: any(named: 'email'), password: any(named: 'password')),
  ).thenThrow(FirebaseAuthException(code: code));

  for (final code in ['invalid-credential', 'wrong-password', 'user-not-found', 'invalid-email']) {
    test('maps $code to InvalidCredentials', () {
      stubThrow(code);

      expect(signIn, throwsA(isA<InvalidCredentials>()));
    });
  }

  test('rethrows other Firebase errors', () {
    stubThrow('network-request-failed');

    expect(signIn, throwsA(isA<FirebaseAuthException>()));
  });
}
