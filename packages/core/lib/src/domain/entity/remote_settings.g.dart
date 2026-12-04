// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RemoteSettings _$RemoteSettingsFromJson(Map<String, dynamic> json) =>
    _RemoteSettings(
      maintenanceModeEnabled: json['maintenanceModeEnabled'] as bool? ?? false,
      minimumRequiredAppVersion:
          json['minimumRequiredAppVersion'] as String? ?? "1.0.0",
      contactUrl:
          json['contactUrl'] as String? ??
          "https://stepstones-prod.web.app/support",
      privacyPolicyUrl:
          json['privacyPolicyUrl'] as String? ??
          "https://stepstones-prod.web.app/privacy",
      termsOfServiceUrl:
          json['termsOfServiceUrl'] as String? ??
          "https://stepstones-prod.web.app/terms",
    );

Map<String, dynamic> _$RemoteSettingsToJson(_RemoteSettings instance) =>
    <String, dynamic>{
      'maintenanceModeEnabled': instance.maintenanceModeEnabled,
      'minimumRequiredAppVersion': instance.minimumRequiredAppVersion,
      'contactUrl': instance.contactUrl,
      'privacyPolicyUrl': instance.privacyPolicyUrl,
      'termsOfServiceUrl': instance.termsOfServiceUrl,
    };
