import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class AchievementsPage extends ConsumerWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RunnaoAppShell(
      appBar: const AppPageHeader(
        eyebrow: 'ACHIEVEMENT SYSTEM',
        title: '成就系統',
        subtitle: '等級、經驗值、獎盃進度全在這裡，持續累積分數就會升級。',
      ),
      child: _buildBody(ref),
      bottomNavigationBar:
          const AppBottomNavBar(active: AppBottomNavItem.achievements),
    );
  }

  Widget _buildBody(WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final level = user?.level ?? 1;
    final xp = user?.xp ?? 0;
    final maxExp = level * 100 + 500;
    final currentTierExpThreshold = level == 1 ? 0 : (level - 1) * 100 + 500;
    final currentExpInTier =
        xp - currentTierExpThreshold < 0 ? 0 : xp - currentTierExpThreshold;
    final maxExpInTier = maxExp - currentTierExpThreshold;
    final expProgress = currentExpInTier / maxExpInTier.clamp(1, 999999);
    final percentProgress = (expProgress * 100).toInt();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      children: [
        SurfaceTile(
          outlineStrong: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'CURRENT TITLE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFAA4B0A),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF7F1F),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Color(0x66B74600), blurRadius: 15),
                      ],
                    ),
                    child: const Icon(
                      Icons.workspace_premium_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '陶跑職人 Lv.$level',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.text,
                          ),
                        ),
                        const Text(
                          '持續累積分數就會往上升級。',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF8D4214),
                          ),
                        ),
                      ],
                    ),
                  ),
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
                    widthFactor: expProgress.clamp(0, 1),
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFFFCA7B), Color(0xFFFF8B2F)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'EXP: $xp / $maxExp',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF994004),
                    ),
                  ),
                  Text(
                    '$percentProgress%',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF994004),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: BentoTile(
                type: 'c',
                label: '累積經驗值',
                value: xp.toString(),
                sub: 'Lv.$level 陶跑職人',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: BentoTile(
                type: 'd',
                label: '逃脫次數',
                value: '${user?.totalEscapes ?? 0} 次',
                sub: '累積歷史',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'TROPHY WALL',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFFAA4B0A),
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 12),
        _buildAchievementTile('準時達人', '連續 10 次在下班後 30 分鐘內完成結算。', 0.8),
        const SizedBox(height: 12),
        _buildAchievementTile('加班退散', '連續 14 天沒有超過 1 小時加班。', 0.45),
        const SizedBox(height: 12),
        _buildAchievementTile(
          '今日最佳演出',
          '同一天完成 5 次以上分享卡儲存。',
          1,
          isUnlocked: true,
        ),
      ],
    );
  }

  Widget _buildAchievementTile(
    String title,
    String desc,
    double progress, {
    bool isUnlocked = false,
  }) {
    return SurfaceTile(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isUnlocked
                  ? const Color(0xFFFF7F1F).withValues(alpha: 0.1)
                  : const Color(0xFFFFF2D6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isUnlocked ? Icons.stars_rounded : Icons.lock_outline_rounded,
              size: 28,
              color: isUnlocked
                  ? const Color(0xFFFF7F1F)
                  : const Color(0xFFD98D5A),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: isUnlocked ? AppTheme.text : const Color(0xFF9B562F),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8D4214),
                  ),
                ),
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
                              : const Color(0xFFCF8859),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            '${(progress * 100).toInt()}%',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: Color(0xFF8C3B00),
            ),
          ),
        ],
      ),
    );
  }
}
