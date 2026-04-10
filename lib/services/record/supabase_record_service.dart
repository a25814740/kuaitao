import 'package:kuaitao/services/record/record_service.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseRecordService implements RecordService {

  SupabaseRecordService(this._client);
  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  Future<List<EscapeRecord>> getRecords(
      {int limit = 20, int offset = 0}) async {
    final userId = _currentUserId;
    if (userId == null) {
      return [];
    }

    final response = await _client
        .from('escape_records')
        .select()
        .eq('user_id', userId)
        .order('actual_time', ascending: false)
        .range(offset, offset + limit - 1);

    return (response as List)
        .map((json) => _mapToEscapeRecord(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<EscapeRecord?> getRecordById(String id) async {
    final userId = _currentUserId;
    if (userId == null) {
      return null;
    }

    final response = await _client
        .from('escape_records')
        .select()
        .eq('id', id)
        .eq('user_id', userId)
        .maybeSingle();

    if (response == null) {
      return null;
    }
    return _mapToEscapeRecord(response);
  }

  @override
  Future<void> saveRecord(EscapeRecord record) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw StateError('Cannot save a record without an authenticated user.');
    }

    await _client.from('escape_records').insert({
      'user_id': userId,
      'actual_time': record.actualTime.toIso8601String(),
      'target_time': record.targetTime.toIso8601String(),
      'diff_seconds': record.diff.inSeconds,
      'status': record.status,
      'score': record.score,
      'note': record.note,
    });
  }

  @override
  Future<void> deleteRecord(String id) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw StateError('Cannot delete a record without an authenticated user.');
    }

    await _client
        .from('escape_records')
        .delete()
        .eq('id', id)
        .eq('user_id', userId);
  }

  @override
  Future<Map<String, dynamic>> getStats() async {
    final userId = _currentUserId;
    if (userId == null) {
      return {
        'totalEscapes': 0,
        'averageScore': 0,
        'bestStreak': 0,
      };
    }

    // Note: Complex stats usually handled via RPC or grouped selects
    // For MVP, we'll fetch a count
    final countResponse = await _client
        .from('escape_records')
        .select('*')
        .eq('user_id', userId)
        .count(CountOption.exact);

    return {
      'totalEscapes': countResponse.count,
      'averageScore': 0, // Placeholder for grouped query
      'bestStreak': 0, // Placeholder
    };
  }

  EscapeRecord _mapToEscapeRecord(Map<String, dynamic> json) {
    return EscapeRecord(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      actualTime: DateTime.parse(json['actual_time'] as String),
      targetTime: DateTime.parse(json['target_time'] as String),
      diff: Duration(seconds: json['diff_seconds'] as int),
      status: json['status'] as String,
      score: json['score'] as int,
      note: json['note'] as String?,
    );
  }
}
