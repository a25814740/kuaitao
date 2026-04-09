import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class AchievementsPage extends ConsumerWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RunnaoAppShell(
      appBar: _buildAppBar(context),
      child: _buildBody(context, ref),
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
            const Text('ACHIEVEMENT SYSTEM',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    color: Color(0xB3A94000))),
            const SizedBox(height: 4),
            Stack(
              children: [
                Text('成就系統',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF8F2F00),
                        letterSpacing: -1.0,
                        shadows: const [
                          Shadow(offset: Offset(3, 3), color: Color(0xFF8F2F00))
                        ])),
                Text('成就系統',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -1.0,
                        shadows: const [
                          Shadow(
                              offset: Offset(2, 2), color: Color(0xFF8F2F00)),
                          Shadow(
                              offset: Offset(-2, 2), color: Color(0xFF8F2F00)),
                          Shadow(
                              offset: Offset(2, -2), color: Color(0xFF8F2F00)),
                          Shadow(
                              offset: Offset(-2, -2), color: Color(0xFF8F2F00)),
                        ])),
              ],
            ),
            const SizedBox(height: 4),
            const Text('紀錄你在職場逃脫中的每一個榮耀里程。',
                style: TextStyle(
                    fontSize: 12, color: Color(0xFF7A3208), height: 1.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final level = user?.level ?? 1;
    final xp = user?.xp ?? 0;

    // Example formula: max XP for a level is level * 100 + 500
    final maxExp = level * 100 + 500;
    // Current tier xp
    int currentTierExpThreshold = (level - 1) * 100 + 500;
    if (level == 1) currentTierExpThreshold = 0;

    final currentExpInTier =
        xp - currentTierExpThreshold < 0 ? 0 : xp - currentTierExpThreshold;
    final maxExpInTier = maxExp - currentTierExpThreshold;
    final double expProgress =
        currentExpInTier / maxExpInTier.clamp(1, double.infinity);
    final int percentProgress = (expProgress * 100).toInt();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        // LEVEL CARD
        SurfaceTile(
          outlineStrong: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('CURRENT TITLE',
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFAA4B0A),
                      letterSpacing: 2)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                        color: Color(0xFFFF7F1F),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Color(0x66B74600), blurRadius: 15)
                        ]),
                    child: const Icon(Icons.workspace_premium_rounded,
                        color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text('陶跑精英 Lv.$level',
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.text)),
                        const Text('下一個稱號：疾風逃跑者',
                            style: TextStyle(
                                fontSize: 13, color: Color(0xFF8D4214))),
                      ])),
                ],
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  height: 12,
                  width: double.infinity,
                  color: const Color(0xFFFFD0AC),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: expProgress,
                    child: Container(
                        decoration: const BoxDecoration(
                            gradient: LinearGradient(colors: [
                      Color(0xFFFFCA7B),
                      Color(0xFFFF8B2F)
                    ]))),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('EXP: $xp / $maxExp',
                    style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF994004))),
                Text('$percentProgress%',
                    style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF994004))),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // SUMMARY GRID
        Row(
          children: [
            Expanded(
                child: BentoTile(
                    type: 'c', label: '成就總分', value: '2,840', sub: '全站前 15%')),
            const SizedBox(width: 12),
            Expanded(
                child: BentoTile(
                    type: 'd', label: '已解鎖成就', value: '18 / 45', sub: '努力收集')),
          ],
        ),
        const SizedBox(height: 24),

        const Text('TROPHY WALL',
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFFAA4B0A),
                letterSpacing: 2)),
        const SizedBox(height: 12),
        _buildAchievementTile('神準衝線手', '在下班 ±1 秒內按下打卡 10 次', 0.8),
        const SizedBox(height: 12),
        _buildAchievementTile('連續陶跑者', '累計連續 14 天準時下班', 0.45),
        const SizedBox(height: 12),
        _buildAchievementTile('加班終結者', '本週加班時間總計少於 5 分鐘', 1.0,
            isUnlocked: true),
      ],
    );
  }

  Widget _buildAchievementTile(String title, String desc, double progress,
      {bool isUnlocked = false}) {
    return SurfaceTile(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: isUnlocked
                    ? const Color(0xFFFF7F1F).withValues(alpha: 0.1)
                    : const Color(0xFFFFF2D6),
                shape: BoxShape.circle),
            child: Icon(
                isUnlocked ? Icons.stars_rounded : Icons.lock_outline_rounded,
                size: 28,
                color: isUnlocked
                    ? const Color(0xFFFF7F1F)
                    : const Color(0xFFD98D5A)),
          ),
          const SizedBox(width: 16),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: isUnlocked
                            ? AppTheme.text
                            : const Color(0xFF9B562F))),
                const SizedBox(height: 4),
                Text(desc,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF8D4214))),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    height: 8,
                    width: double.infinity,
                    color: const Color(0xFFFFFAF1),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progress,
                      child: Container(
                          decoration: BoxDecoration(
                              color: isUnlocked
                                  ? const Color(0xFFFF7F1F)
                                  : const Color(0xFFCF8859))),
                    ),
                  ),
                ),
              ])),
          const SizedBox(width: 16),
          Text('${(progress * 100).toInt()}%',
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF8C3B00))),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return const AppBottomNavBar(active: AppBottomNavItem.achievements);
  }
}
