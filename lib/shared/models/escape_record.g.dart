// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'escape_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EscapeRecordImpl _$$EscapeRecordImplFromJson(Map<String, dynamic> json) =>
    _$EscapeRecordImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      actualTime: DateTime.parse(json['actualTime'] as String),
      targetTime: DateTime.parse(json['targetTime'] as String),
      diff: Duration(microseconds: (json['diff'] as num).toInt()),
      status: json['status'] as String,
      score: (json['score'] as num).toInt(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$EscapeRecordImplToJson(_$EscapeRecordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'actualTime': instance.actualTime.toIso8601String(),
      'targetTime': instance.targetTime.toIso8601String(),
      'diff': instance.diff.inMicroseconds,
      'status': instance.status,
      'score': instance.score,
      'note': instance.note,
    };
