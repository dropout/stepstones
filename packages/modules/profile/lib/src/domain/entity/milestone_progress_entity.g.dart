// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_progress_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MilestoneProgressEntity _$MilestoneProgressEntityFromJson(
  Map<String, dynamic> json,
) => _MilestoneProgressEntity(
  completedDaysCount: (json['completedDaysCount'] as num?)?.toInt() ?? 0,
  targetDaysCount: (json['targetDaysCount'] as num?)?.toInt() ?? 7,
);

Map<String, dynamic> _$MilestoneProgressEntityToJson(
  _MilestoneProgressEntity instance,
) => <String, dynamic>{
  'completedDaysCount': instance.completedDaysCount,
  'targetDaysCount': instance.targetDaysCount,
};
