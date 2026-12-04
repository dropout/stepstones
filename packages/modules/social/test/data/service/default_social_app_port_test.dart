import 'package:firebase_provider/firebase_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:social/src/data/service/default_social_app_port.dart';

class _MockFirebaseRemoteConfig extends Mock implements FirebaseRemoteConfig {}

void main() {
  late _MockFirebaseRemoteConfig remoteConfig;
  late DefaultSocialAppPort port;

  setUp(() {
    remoteConfig = _MockFirebaseRemoteConfig();
    port = DefaultSocialAppPort(remoteConfig: remoteConfig);
  });

  test('reads presence retention hours from remote config', () async {
    when(() => remoteConfig.getInt(presenceRetentionHoursKey)).thenReturn(12);
    expect(await port.getPresenceRetention(), const Duration(hours: 12));
  });

  test('returns null when the value is missing or not positive', () async {
    when(() => remoteConfig.getInt(presenceRetentionHoursKey)).thenReturn(0);
    expect(await port.getPresenceRetention(), isNull);
  });
}
