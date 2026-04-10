import 'package:kuaitao/core/storage/shared_prefs.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_providers.g.dart';

class NotificationPreferences {

  const NotificationPreferences({
    required this.dailyReminder,
    required this.sprintReminder,
    required this.friendNudge,
  });
  final bool dailyReminder;
  final bool sprintReminder;
  final bool friendNudge;

  NotificationPreferences copyWith({
    bool? dailyReminder,
    bool? sprintReminder,
    bool? friendNudge,
  }) {
    return NotificationPreferences(
      dailyReminder: dailyReminder ?? this.dailyReminder,
      sprintReminder: sprintReminder ?? this.sprintReminder,
      friendNudge: friendNudge ?? this.friendNudge,
    );
  }
}

@riverpod
class NotificationPreferencesController
    extends _$NotificationPreferencesController {
  static const _dailyReminderKey = 'notifications_daily_reminder';
  static const _sprintReminderKey = 'notifications_sprint_reminder';
  static const _friendNudgeKey = 'notifications_friend_nudge';

  @override
  NotificationPreferences build() {
    return NotificationPreferences(
      dailyReminder: SharedPrefs.getBool(_dailyReminderKey) ?? true,
      sprintReminder: SharedPrefs.getBool(_sprintReminderKey) ?? true,
      friendNudge: SharedPrefs.getBool(_friendNudgeKey) ?? true,
    );
  }

  Future<void> updateDailyReminder(bool enabled) async {
    state = state.copyWith(dailyReminder: enabled);
    await SharedPrefs.setBool(_dailyReminderKey, enabled);
  }

  Future<void> updateSprintReminder(bool enabled) async {
    state = state.copyWith(sprintReminder: enabled);
    await SharedPrefs.setBool(_sprintReminderKey, enabled);
  }

  Future<void> updateFriendNudge(bool enabled) async {
    state = state.copyWith(friendNudge: enabled);
    await SharedPrefs.setBool(_friendNudgeKey, enabled);
  }
}
