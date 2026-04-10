import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/shared/providers/notification_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class NotificationSettingsPage extends ConsumerWidget {
  const NotificationSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(notificationPreferencesControllerProvider);
    final targetTime = ref.watch(targetTimeNotifierProvider);

    return RunnaoAppShell(
      appBar: const AppPageHeader(
        eyebrow: 'NOTIFICATIONS',
        title: '通知設定',
        subtitle: '目前先管理提醒開關，等原生排程接上後這裡會直接控制真通知。',
        showBackButton: true,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          SurfaceTile(
            outlineStrong: true,
            child: _PreviewCard(
              targetHour: targetTime.hour,
              targetMinute: targetTime.minute,
            ),
          ),
          const SizedBox(height: 16),
          SurfaceTile(
            child: Column(
              children: [
                _NotificationRow(
                  title: '每日下班提醒',
                  subtitle: '在下班時間送出提醒',
                  value: preferences.dailyReminder,
                  onChanged: (value) => ref
                      .read(notificationPreferencesControllerProvider.notifier)
                      .updateDailyReminder(value),
                ),
                _NotificationRow(
                  title: '最後衝刺提醒',
                  subtitle: '下班前 10 分鐘提醒你準備陶跑',
                  value: preferences.sprintReminder,
                  onChanged: (value) => ref
                      .read(notificationPreferencesControllerProvider.notifier)
                      .updateSprintReminder(value),
                ),
                _NotificationRow(
                  title: '好友 nudges',
                  subtitle: '好友還沒動時發送提醒示意',
                  value: preferences.friendNudge,
                  onChanged: (value) => ref
                      .read(notificationPreferencesControllerProvider.notifier)
                      .updateFriendNudge(value),
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {

  const _PreviewCard({
    required this.targetHour,
    required this.targetMinute,
  });
  final int targetHour;
  final int targetMinute;

  @override
  Widget build(BuildContext context) {
    final sprintMinuteTotal = targetHour * 60 + targetMinute - 10;
    final sprintHour = ((sprintMinuteTotal ~/ 60) % 24 + 24) % 24;
    final sprintMinute = ((sprintMinuteTotal % 60) + 60) % 60;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '通知預覽',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: AppTheme.text,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '每日提醒：${targetHour.toString().padLeft(2, '0')}:${targetMinute.toString().padLeft(2, '0')}',
          style: const TextStyle(fontSize: 14, color: Color(0xFF8D4214)),
        ),
        const SizedBox(height: 6),
        Text(
          '衝刺提醒：${sprintHour.toString().padLeft(2, '0')}:${sprintMinute.toString().padLeft(2, '0')}',
          style: const TextStyle(fontSize: 14, color: Color(0xFF8D4214)),
        ),
      ],
    );
  }
}

class _NotificationRow extends StatelessWidget {

  const _NotificationRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.isLast = false,
  });
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: Color(0x1FBF5515))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style:
                      const TextStyle(fontSize: 13, color: Color(0xFF8D4214)),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppTheme.primaryOrange,
          ),
        ],
      ),
    );
  }
}
