import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_settings.freezed.dart';

@freezed
sealed class ProfileSettings with _$ProfileSettings {
  static const String statsEnabledKey = 'statsEnabled';
  static const String usePresenceFeatureKey = 'usePresenceFeature';

  const factory ProfileSettings({
    @Default(true) bool statsEnabled,
    @Default(true) bool usePresenceFeature,
    @Default(false) bool statsAuditEnabled,
  }) = _ProfileSettings;
}
