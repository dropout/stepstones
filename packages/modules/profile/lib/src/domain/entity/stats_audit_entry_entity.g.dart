// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_audit_entry_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatsAuditEntryEntity _$StatsAuditEntryEntityFromJson(
  Map<String, dynamic> json,
) => _StatsAuditEntryEntity(
  rule: $enumDecode(_$StatsAuditRuleEnumMap, json['rule']),
  trigger: $enumDecode(_$StatsAuditTriggerEnumMap, json['trigger']),
  at: const DateTimeConverter().fromJson((json['at'] as num).toInt()),
  lastSessionDate: const DateTimeOrNullConverter().fromJson(
    (json['lastSessionDate'] as num?)?.toInt(),
  ),
  sessionStart: const DateTimeOrNullConverter().fromJson(
    (json['sessionStart'] as num?)?.toInt(),
  ),
  consecutiveDaysBefore: (json['consecutiveDaysBefore'] as num).toInt(),
  consecutiveDaysAfter: (json['consecutiveDaysAfter'] as num).toInt(),
  milestoneDaysBefore: (json['milestoneDaysBefore'] as num).toInt(),
  milestoneDaysAfter: (json['milestoneDaysAfter'] as num).toInt(),
  usedCache: json['usedCache'] as bool?,
  expireAt: const DateTimeConverter().fromJson(
    (json['expireAt'] as num).toInt(),
  ),
);

Map<String, dynamic> _$StatsAuditEntryEntityToJson(
  _StatsAuditEntryEntity instance,
) => <String, dynamic>{
  'rule': _$StatsAuditRuleEnumMap[instance.rule]!,
  'trigger': _$StatsAuditTriggerEnumMap[instance.trigger]!,
  'at': const DateTimeConverter().toJson(instance.at),
  'lastSessionDate': const DateTimeOrNullConverter().toJson(
    instance.lastSessionDate,
  ),
  'sessionStart': const DateTimeOrNullConverter().toJson(instance.sessionStart),
  'consecutiveDaysBefore': instance.consecutiveDaysBefore,
  'consecutiveDaysAfter': instance.consecutiveDaysAfter,
  'milestoneDaysBefore': instance.milestoneDaysBefore,
  'milestoneDaysAfter': instance.milestoneDaysAfter,
  'usedCache': instance.usedCache,
  'expireAt': const DateTimeConverter().toJson(instance.expireAt),
};

const _$StatsAuditRuleEnumMap = {
  StatsAuditRule.consecutiveReset: 'consecutiveReset',
  StatsAuditRule.milestoneReset: 'milestoneReset',
  StatsAuditRule.milestoneCompleted: 'milestoneCompleted',
  StatsAuditRule.nearMiss: 'nearMiss',
};

const _$StatsAuditTriggerEnumMap = {
  StatsAuditTrigger.session: 'session',
  StatsAuditTrigger.validation: 'validation',
};
