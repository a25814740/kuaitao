// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkRecordImpl _$$WorkRecordImplFromJson(Map<String, dynamic> json) =>
    _$WorkRecordImpl(
      id: json['id'] as String,
      actualTime: DateTime.parse(json['actualTime'] as String),
      targetTime: DateTime.parse(json['targetTime'] as String),
      status: $enumDecode(_$OffDutyStatusEnumMap, json['status']),
      diffInMinutes: (json['diffInMinutes'] as num).toInt(),
      mood: json['mood'] as String?,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$WorkRecordImplToJson(_$WorkRecordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'actualTime': instance.actualTime.toIso8601String(),
      'targetTime': instance.targetTime.toIso8601String(),
      'status': _$OffDutyStatusEnumMap[instance.status]!,
      'diffInMinutes': instance.diffInMinutes,
      'mood': instance.mood,
      'note': instance.note,
    };

const _$OffDutyStatusEnumMap = {
  OffDutyStatus.early: 'early',
  OffDutyStatus.onTime: 'onTime',
  OffDutyStatus.late: 'late',
};
