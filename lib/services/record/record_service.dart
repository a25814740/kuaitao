import 'package:kuaitao/shared/models/escape_record.dart';

abstract class RecordService {
  Future<List<EscapeRecord>> getRecords({int limit = 20, int offset = 0});
  Future<EscapeRecord?> getRecordById(String id);
  Future<void> saveRecord(EscapeRecord record);
  Future<void> deleteRecord(String id);
  Future<Map<String, dynamic>> getStats();
}
