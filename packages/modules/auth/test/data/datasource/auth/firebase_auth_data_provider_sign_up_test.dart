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

  Future<void> signUp() => provider.signUpWithEmailAndPassword(email: 'user@example.com', password: 'secret');

  void stubThrow(String code) => when(
    () => auth.createUserWithEmailAndPassword(email: any(named: 'email'), password: any(named: 'password')),
  ).thenThrow(FirebaseAuthException(code: code));

  final expected = <String, TypeMatcher<Exception>>{
    'email-already-in-use': isA<EmailAlreadyInUse>(),
    'weak-password': isA<WeakPassword>(),
    'invalid-email': isA<InvalidEmail>(),
  };
  for (final MapEntry(key: code, value: matcher) in expected.entries) {
    test('maps $code', () {
      stubThrow(code);

      expect(signUp, throwsA(matcher));
    });
  }

  test('rethrows other Firebase errors', () {
    stubThrow('network-request-failed');

    expect(signUp, throwsA(isA<FirebaseAuthException>()));
  });
}
