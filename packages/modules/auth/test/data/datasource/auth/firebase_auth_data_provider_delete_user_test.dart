import 'package:auth/src/data/datasource/auth/exception.dart';
import 'package:auth/src/data/datasource/auth/firebase_auth_data_provider.dart';
import 'package:firebase_provider/firebase_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockFirebaseAuth extends Mock implements FirebaseAuth {}
class _MockUser extends Mock implements User {}

// User is the firebase package User type.

void main() {
  late _MockFirebaseAuth auth;
  late _MockUser user;
  late FirebaseAuthDataProvider provider;

  setUp(() {
    auth = _MockFirebaseAuth();
    user = _MockUser();
    when(() => auth.currentUser).thenReturn(user);
    provider = FirebaseAuthDataProvider(auth);
  });

  test('deletes the current user', () async {
    when(() => user.delete()).thenAnswer((_) async {});

    await provider.deleteUser();

    verify(() => user.delete()).called(1);
  });

  test('maps requires-recent-login to RequiresRecentLogin', () {
    when(() => user.delete()).thenThrow(FirebaseAuthException(code: 'requires-recent-login'));

    expect(provider.deleteUser, throwsA(isA<RequiresRecentLogin>()));
  });

  test('rethrows other Firebase errors', () {
    when(() => user.delete()).thenThrow(FirebaseAuthException(code: 'network-request-failed'));

    expect(provider.deleteUser, throwsA(isA<FirebaseAuthException>()));
  });
}
