import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'remote_settings.freezed.dart';
part 'remote_settings.g.dart';

@freezed
sealed class RemoteSettings with _$RemoteSettings {

  const RemoteSettings._();

  factory RemoteSettings({
    @Default(false) bool maintenanceModeEnabled,
    @Default("1.0.0") String minimumRequiredAppVersion,
    @Default("https://stepstones-prod.web.app/support") String contactUrl,
    @Default("https://stepstones-prod.web.app/privacy") String privacyPolicyUrl,
    @Default("https://stepstones-prod.web.app/terms") String termsOfServiceUrl,
  }) = _RemoteSettings;

  factory RemoteSettings.fromJson(Map<String, Object?> json) =>
    _$RemoteSettingsFromJson(json);

}
