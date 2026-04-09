import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/shared/providers/notification_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class NotificationSettingsPage extends ConsumerWidget {
  const NotificationSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(notificationPreferencesControllerProvider);
    final targetTime = ref.watch(targetTimeNotifierProvider);
    final previewTime = TimeOfDay(
      hour: targetTime.hour,
      minute: targetTime.minute,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('通知設定')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _PreviewCard(previewTime: previewTime),
          const SizedBox(height: 16),
          SwitchListTile.adaptive(
            title: const Text('每日下班提醒'),
            subtitle: const Text('在你設定的下班時間前提醒今天該衝線了'),
            value: preferences.dailyReminder,
            onChanged: (value) => ref
                .read(notificationPreferencesControllerProvider.notifier)
                .updateDailyReminder(value),
          ),
          SwitchListTile.adaptive(
            title: const Text('最後衝刺提醒'),
            subtitle: const Text('下班前 10 分鐘提醒，避免差一秒錯過滿分區'),
            value: preferences.sprintReminder,
            onChanged: (value) => ref
                .read(notificationPreferencesControllerProvider.notifier)
                .updateSprintReminder(value),
          ),
          SwitchListTile.adaptive(
            title: const Text('朋友連勝 nudges'),
            subtitle: const Text('朋友還沒打卡時提醒你去敲他一下'),
            value: preferences.friendNudge,
            onChanged: (value) => ref
                .read(notificationPreferencesControllerProvider.notifier)
                .updateFriendNudge(value),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF6EA),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0x33BF5515)),
            ),
            child: const Text(
              '目前先把提醒偏好與時間設定存好。下一步接真正的系統通知時，會直接沿用這套設定，不需要重做 UI。',
              style: TextStyle(height: 1.6, color: Color(0xFF8D4214)),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final TimeOfDay previewTime;

  const _PreviewCard({required this.previewTime});

  @override
  Widget build(BuildContext context) {
    final dailyHour = previewTime.hour.toString().padLeft(2, '0');
    final dailyMinute = previewTime.minute.toString().padLeft(2, '0');
    final sprintTime = TimeOfDay(
      hour: previewTime.hour,
      minute: previewTime.minute,
    ).replacing(
      minute: (previewTime.minute - 10) % 60,
      hour: previewTime.minute >= 10
          ? previewTime.hour
          : (previewTime.hour - 1) % 24,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1DE),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '提醒預覽',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFF6E2400),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '每日提醒：$dailyHour:$dailyMinute',
            style: const TextStyle(color: Color(0xFF8D4214)),
          ),
          Text(
            '衝刺提醒：${sprintTime.hour.toString().padLeft(2, '0')}:${sprintTime.minute.toString().padLeft(2, '0')}',
            style: const TextStyle(color: Color(0xFF8D4214)),
          ),
        ],
      ),
    );
  }
}
