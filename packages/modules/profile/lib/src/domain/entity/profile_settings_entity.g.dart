// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_settings_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileSettingsEntity _$ProfileSettingsEntityFromJson(
  Map<String, dynamic> json,
) => _ProfileSettingsEntity(
  statsEnabled: json['statsEnabled'] as bool? ?? true,
  usePresenceFeature: json['usePresenceFeature'] as bool? ?? true,
  statsAuditEnabled: json['statsAuditEnabled'] as bool? ?? false,
);

Map<String, dynamic> _$ProfileSettingsEntityToJson(
  _ProfileSettingsEntity instance,
) => <String, dynamic>{
  'statsEnabled': instance.statsEnabled,
  'usePresenceFeature': instance.usePresenceFeature,
  'statsAuditEnabled': instance.statsAuditEnabled,
};
