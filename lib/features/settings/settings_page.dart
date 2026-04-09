import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/core/constants/app_strings.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetTime = ref.watch(targetTimeNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('設定')),
      body: ListView(
        children: [
          _SectionHeader(title: AppStrings.homeDashboard),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text('每日預設下班時間'),
            trailing: Text(
              '${targetTime.hour}:${targetTime.minute.toString().padLeft(2, '0')}',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime:
                    TimeOfDay(hour: targetTime.hour, minute: targetTime.minute),
              );
              if (time != null) {
                ref
                    .read(targetTimeNotifierProvider.notifier)
                    .updateTargetTime(time.hour, time.minute);
              }
            },
          ),
          const Divider(),
          _SectionHeader(title: '帳號設定'),
          ListTile(
            leading: const Icon(Icons.security),
            title: const Text('帳號與安全'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/security'),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: const Text('通知設定'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/notifications'),
          ),
          const Divider(),
          _SectionHeader(title: '關於'),
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: const Text('服務條款'),
            onTap: () => context.push('/legal/terms'),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('隱私權政策'),
            onTap: () => context.push('/legal/privacy'),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('版本資訊'),
            trailing: const Text('1.0.0 (Beta)'),
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red)),
              // B16 Fix: await logout to ensure completion before router redirect
              onPressed: () async {
                await ref.read(authControllerProvider.notifier).logout();
              },
              child: const Text('登出帳號'),
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
