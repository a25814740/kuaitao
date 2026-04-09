import 'package:freezed_annotation/freezed_annotation.dart';

part 'work_record.freezed.dart';
part 'work_record.g.dart';

enum OffDutyStatus {
  @JsonValue('early')
  early,
  @JsonValue('onTime')
  onTime,
  @JsonValue('late')
  late,
}

@freezed
class WorkRecord with _$WorkRecord {
  const factory WorkRecord({
    required String id,
    required DateTime actualTime,
    required DateTime targetTime,
    required OffDutyStatus status,
    required int diffInMinutes,
    String? mood,
    String? note,
  }) = _WorkRecord;

  factory WorkRecord.fromJson(Map<String, dynamic> json) => _$WorkRecordFromJson(json);
}
