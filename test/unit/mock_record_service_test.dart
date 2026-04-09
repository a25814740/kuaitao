import 'package:flutter_test/flutter_test.dart';
import 'package:kuaitao/core/storage/shared_prefs.dart';
import 'package:kuaitao/services/record/mock_record_service.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late MockRecordService recordService;

  EscapeRecord buildRecord(String id) {
    return EscapeRecord(
      id: id,
      userId: 'mock-user-123',
      actualTime: DateTime(2026, 4, 9, 18, 5),
      targetTime: DateTime(2026, 4, 9, 18, 0),
      diff: const Duration(minutes: 5),
      status: 'late',
      score: 70,
      note: '今天又差一點，真的是差一點點。',
    );
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedPrefs.init();
    recordService = MockRecordService();
  });

  test('saveRecord persists records for the next service instance', () async {
    final record = buildRecord('record-1');

    await recordService.saveRecord(record);

    final reloadedService = MockRecordService();
    final records = await reloadedService.getRecords();

    expect(records, hasLength(1));
    expect(records.first.id, 'record-1');
    expect(records.first.note, contains('差一點'));
  });

  test('deleteRecord removes persisted records', () async {
    final record = buildRecord('record-2');

    await recordService.saveRecord(record);
    await recordService.deleteRecord('record-2');

    final reloadedService = MockRecordService();
    final records = await reloadedService.getRecords();

    expect(records, isEmpty);
  });
}
