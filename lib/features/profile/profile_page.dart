import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/constants/app_strings.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return RunnaoAppShell(
      appBar: _buildAppBar(context),
      child: authState.when(
        data: (user) => _buildBody(context, user),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(100),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('USER PROFILE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 3, color: Color(0xB3A94000))),
            const SizedBox(height: 4),
            Stack(
              children: [
                Text('我的', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: const Color(0xFF8F2F00), letterSpacing: -1.0, shadows: const [Shadow(offset: Offset(3, 3), color: Color(0xFF8F2F00))])),
                Text('我的', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1.0, shadows: const [
                  Shadow(offset: Offset(2, 2), color: Color(0xFF8F2F00)),
                  Shadow(offset: Offset(-2, 2), color: Color(0xFF8F2F00)),
                  Shadow(offset: Offset(2, -2), color: Color(0xFF8F2F00)),
                  Shadow(offset: Offset(-2, -2), color: Color(0xFF8F2F00)),
                ])),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, AppUser? user) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        // USER HEADER
        SurfaceTile(
          child: Row(
            children: [
              const CircleAvatar(radius: 36, backgroundColor: Color(0xFFD98D5A), child: Icon(Icons.person, size: 40, color: Colors.white)),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.displayName ?? '陶跑戰士', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.text)),
                    const SizedBox(height: 4),
                    Text(user?.email ?? '', style: const TextStyle(fontSize: 13, color: Color(0xFF8D4214))),
                  ],
                ),
              ),
              IconButton(icon: const Icon(Icons.settings_outlined, color: Color(0xFFAA4B0A)), onPressed: () => context.push('/settings')),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // STATS GRID
        Row(
          children: [
            Expanded(child: BentoTile(type: 'a', label: '最高分次數', value: '9 次', sub: '滿分命中')),
            const SizedBox(width: 12),
            Expanded(child: BentoTile(type: 'b', label: '目前等級', value: 'Lv.12', sub: '成長中')),
            const SizedBox(width: 12),
            Expanded(child: BentoTile(type: 'c', label: '本週加班', value: '2.8h', sub: '可再下降')),
          ],
        ),
        const SizedBox(height: 24),

        // SETTINGS LIST
        const Text('SYSTEM SETTINGS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFFAA4B0A), letterSpacing: 2)),
        const SizedBox(height: 12),
        SurfaceTile(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _buildSettingBtn('編輯個人資料', () {}),
              Consumer(builder: (ctx, ref, _) {
                return _buildSettingBtn('設定下班時間', () async {
                  final targetTime = ref.read(targetTimeNotifierProvider);
                  final time = await showTimePicker(
                    context: ctx,
                    initialTime: TimeOfDay(hour: targetTime.hour, minute: targetTime.minute),
                    helpText: '設定下班時間',
                  );
                  if (time != null) {
                    ref.read(targetTimeNotifierProvider.notifier).updateTargetTime(time.hour, time.minute);
                    if (ctx.mounted) {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(content: Text('下班時間已設定為 ${time.hour}:${time.minute.toString().padLeft(2, "0")}'),
                          backgroundColor: const Color(0xFFFF7A1A)),
                      );
                    }
                  }
                });
              }),
              _buildSettingBtn('通知設定', () {}),
              _buildSettingBtn('隱私權與條款', () => context.push('/legal/privacy')),
              Consumer(builder: (ctx, ref, _) {
                return _buildSettingBtn('登出遊戲', () async {
                  final confirmed = await showDialog<bool>(
                    context: ctx,
                    builder: (dialogCtx) => AlertDialog(
                      title: const Text('登出確認'),
                      content: const Text('確定要登出吗？'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(dialogCtx, false), child: const Text('取消')),
                        TextButton(
                          onPressed: () => Navigator.pop(dialogCtx, true),
                          child: const Text('登出', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                  if (confirmed == true) {
                    await ref.read(authControllerProvider.notifier).logout();
                  }
                }, isDestructive: true);
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingBtn(String text, VoidCallback onTap, {bool isDestructive = false}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0x1FBF5515)))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDestructive ? Colors.redAccent : AppTheme.text)),
            Icon(Icons.chevron_right_rounded, color: isDestructive ? Colors.redAccent : const Color(0xFF8D4214)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xE6FFF7EB),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x2EA33B00), width: 3),
        boxShadow: const [BoxShadow(color: Color(0x428A2D1A), offset: Offset(0, 16), blurRadius: 40)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavBtn('✨', '首頁', false, () => context.go('/home')),
          _buildNavBtn('🕒', '紀錄', false, () => context.go('/history')),
          _buildNavBtn('👥', '社交', false, () => context.go('/feeds')),
          _buildNavBtn('🏆', '排行', false, () => context.go('/leaderboard')),
          _buildNavBtn('🔥', '成就', false, () => context.go('/achievements')),
          _buildNavBtn('🙂', '我的', true, () {}),
        ],
      ),
    );
  }

  Widget _buildNavBtn(String icon, String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5), // BUI Fix: Reduce vertical padding
        decoration: active ? BoxDecoration(color: const Color(0xFFFF7F1F), borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Color(0x3DB74600), offset: Offset(0, 8), blurRadius: 18)]) : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icon, style: const TextStyle(fontSize: 16)),
            Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: active ? Colors.white : const Color(0xFF9B4307))),
          ],
        ),
      ),
    );
  }
}
