import 'package:freezed_annotation/freezed_annotation.dart';

part 'escape_record.freezed.dart';
part 'escape_record.g.dart';

@freezed
class EscapeRecord with _$EscapeRecord {
  const factory EscapeRecord({
    required String id,
    required String userId,
    required DateTime actualTime,
    required DateTime targetTime,
    required Duration diff,
    required String status, // 'on-time', 'late', 'early'
    required int score,
    String? note,
  }) = _EscapeRecord;

  factory EscapeRecord.fromJson(Map<String, dynamic> json) => _$EscapeRecordFromJson(json);
}
