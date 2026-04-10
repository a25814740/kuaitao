import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/branded_dialog.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targetTime = ref.watch(targetTimeNotifierProvider);

    return RunnaoAppShell(
      appBar: const AppPageHeader(
        eyebrow: 'SETTINGS',
        title: '設定',
        subtitle: '所有應用程式設定集中在這裡，包含下班時間、安全設定與法務頁面。',
        showBackButton: true,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          SurfaceTile(
            outlineStrong: true,
            child: Column(
              children: [
                _SettingsRow(
                  icon: Icons.schedule_rounded,
                  title: '下班時間',
                  subtitle:
                      '${targetTime.hour}:${targetTime.minute.toString().padLeft(2, '0')}',
                  onTap: () async {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay(
                        hour: targetTime.hour,
                        minute: targetTime.minute,
                      ),
                    );
                    if (time != null) {
                      ref
                          .read(targetTimeNotifierProvider.notifier)
                          .updateTargetTime(time.hour, time.minute);
                    }
                  },
                ),
                _SettingsRow(
                  icon: Icons.shield_outlined,
                  title: '帳號安全',
                  subtitle: '更新密碼與帳號保護資訊',
                  onTap: () => context.push('/settings/security'),
                ),
                _SettingsRow(
                  icon: Icons.notifications_none_rounded,
                  title: '通知設定',
                  subtitle: '管理提醒與好友 nudges',
                  onTap: () => context.push('/settings/notifications'),
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceTile(
            child: Column(
              children: [
                _SettingsRow(
                  icon: Icons.description_outlined,
                  title: '服務條款',
                  subtitle: '查看 App 使用規則',
                  onTap: () => context.push('/legal/terms'),
                ),
                _SettingsRow(
                  icon: Icons.privacy_tip_outlined,
                  title: '隱私權政策',
                  subtitle: '了解資料如何被使用',
                  onTap: () => context.push('/legal/privacy'),
                ),
                const _SettingsRow(
                  icon: Icons.info_outline_rounded,
                  title: '版本資訊',
                  subtitle: '0.1.0+1',
                  isStatic: true,
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceTile(
            child: _SettingsRow(
              icon: Icons.logout_rounded,
              title: '登出',
              subtitle: '結束目前帳號登入',
              iconColor: const Color(0xFFC94532),
              titleColor: const Color(0xFFC94532),
              isLast: true,
              onTap: () => _confirmLogout(context, ref),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => BrandedDialog(
        eyebrow: '登出帳號',
        title: '確定要登出嗎？',
        icon: Icons.logout_rounded,
        content: const Text(
          '登出後會回到登入入口，但本地紀錄不會被清掉。',
          style: TextStyle(fontSize: 15, color: AppTheme.text2, height: 1.6),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('登出'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(authControllerProvider.notifier).logout();
    }
  }
}

class _SettingsRow extends StatelessWidget {

  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.isLast = false,
    this.isStatic = false,
    this.iconColor,
    this.titleColor,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool isLast;
  final bool isStatic;
  final Color? iconColor;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isStatic ? null : onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : const Border(
                  bottom: BorderSide(color: Color(0x1FBF5515)),
                ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF2D6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: iconColor ?? AppTheme.primaryOrange,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: titleColor ?? AppTheme.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8D4214),
                    ),
                  ),
                ],
              ),
            ),
            if (!isStatic)
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF8D4214),
              ),
          ],
        ),
      ),
    );
  }
}
