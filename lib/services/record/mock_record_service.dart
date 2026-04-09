import 'dart:convert';

import 'package:kuaitao/core/storage/shared_prefs.dart';
import 'package:kuaitao/services/record/record_service.dart';
import 'package:kuaitao/shared/models/escape_record.dart';

class MockRecordService implements RecordService {
  static const _recordsKey = 'mock_escape_records';
  final List<EscapeRecord> _records = [];
  bool _isLoaded = false;

  Future<void> _ensureLoaded() async {
    if (_isLoaded) {
      return;
    }

    final raw = SharedPrefs.getString(_recordsKey);
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _records
        ..clear()
        ..addAll(
          decoded.map(
              (item) => EscapeRecord.fromJson(item as Map<String, dynamic>)),
        );
    }
    _isLoaded = true;
  }

  Future<void> _persist() async {
    final payload =
        jsonEncode(_records.map((record) => record.toJson()).toList());
    await SharedPrefs.setString(_recordsKey, payload);
  }

  @override
  Future<List<EscapeRecord>> getRecords(
      {int limit = 20, int offset = 0}) async {
    await _ensureLoaded();
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return _records.reversed.skip(offset).take(limit).toList();
  }

  @override
  Future<EscapeRecord?> getRecordById(String id) async {
    await _ensureLoaded();
    for (final record in _records) {
      if (record.id == id) {
        return record;
      }
    }
    return null;
  }

  @override
  Future<void> saveRecord(EscapeRecord record) async {
    await _ensureLoaded();
    await Future<void>.delayed(const Duration(milliseconds: 800));
    _records.add(record);
    await _persist();
  }

  @override
  Future<void> deleteRecord(String id) async {
    await _ensureLoaded();
    _records.removeWhere((r) => r.id == id);
    await _persist();
  }

  @override
  Future<Map<String, dynamic>> getStats() async {
    await _ensureLoaded();
    return {
      'totalEscapes': _records.length,
      'averageScore': _records.isEmpty
          ? 0
          : (_records.map((e) => e.score).reduce((a, b) => a + b) /
                  _records.length)
              .round(),
      'bestStreak': 5, // Mock value
    };
  }
}
