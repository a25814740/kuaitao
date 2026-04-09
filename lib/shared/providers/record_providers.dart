import 'package:kuaitao/core/storage/shared_prefs.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:kuaitao/shared/providers/data_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'record_providers.g.dart';

const _targetTimePrefsKey = 'daily_target_time';

@riverpod
class RecordNotifier extends _$RecordNotifier {
  @override
  Future<List<EscapeRecord>> build() {
    return ref.watch(recordServiceProvider).getRecords(limit: 50);
  }

  Future<void> addRecord(EscapeRecord record) async {
    final previousState = state;
    state = AsyncValue.data([record, ...?state.value]);

    try {
      await ref.read(recordServiceProvider).saveRecord(record);
    } catch (_) {
      state = previousState;
      rethrow;
    }
  }

  Future<void> deleteRecord(String id) async {
    final previousState = state;
    state = AsyncValue.data(
      state.value?.where((r) => r.id != id).toList() ?? [],
    );

    try {
      await ref.read(recordServiceProvider).deleteRecord(id);
    } catch (_) {
      state = previousState;
      rethrow;
    }
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(recordServiceProvider).getRecords(limit: 50),
    );
  }
}

@riverpod
class TargetTimeNotifier extends _$TargetTimeNotifier {
  @override
  DateTime build() {
    final now = DateTime.now();
    final stored = SharedPrefs.getString(_targetTimePrefsKey);
    if (stored != null && stored.contains(':')) {
      final parts = stored.split(':');
      final hour = int.tryParse(parts.first) ?? 18;
      final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
      return DateTime(now.year, now.month, now.day, hour, minute);
    }

    return DateTime(now.year, now.month, now.day, 18, 0);
  }

  void updateTargetTime(int hour, int minute) {
    final now = DateTime.now();
    state = DateTime(now.year, now.month, now.day, hour, minute);
    SharedPrefs.setString(
      _targetTimePrefsKey,
      '$hour:${minute.toString().padLeft(2, '0')}',
    );
  }
}
