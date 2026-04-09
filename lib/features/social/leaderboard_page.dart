import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/features/social/social_providers.dart';
import 'package:kuaitao/services/social/leaderboard_service.dart';

class LeaderboardPage extends ConsumerWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: RunnaoAppShell(
        appBar: const _LeaderboardHeader(),
        bottomNavigationBar:
            const AppBottomNavBar(active: AppBottomNavItem.leaderboard),
        child: TabBarView(
          children: [
            _LeaderboardTab(provider: globalLeaderboardProvider),
            _LeaderboardTab(provider: friendLeaderboardProvider),
            _LeaderboardTab(provider: weeklyLeaderboardProvider),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const _LeaderboardHeader();

  @override
  Size get preferredSize => const Size.fromHeight(196);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'RANKING SYSTEM',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 3,
                color: Color(0xB3A94000),
              ),
            ),
            const SizedBox(height: 4),
            Stack(
              children: const [
                Text(
                  '排行榜',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF8F2F00),
                    letterSpacing: -1,
                    shadows: [
                      Shadow(offset: Offset(3, 3), color: Color(0xFF8F2F00)),
                    ],
                  ),
                ),
                Text(
                  '排行榜',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                    shadows: [
                      Shadow(offset: Offset(2, 2), color: Color(0xFF8F2F00)),
                      Shadow(offset: Offset(-2, 2), color: Color(0xFF8F2F00)),
                      Shadow(offset: Offset(2, -2), color: Color(0xFF8F2F00)),
                      Shadow(offset: Offset(-2, -2), color: Color(0xFF8F2F00)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              '只有 Top Escapers 會捲動，上方說明、分頁和你的名次會固定在可視範圍內。',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF7A3208),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 48,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0x1FBF5515),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: const Color(0xFFFF7F1F),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x3DB74600),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                    ),
                  ],
                ),
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF9B4307),
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
                tabs: const [
                  Tab(text: '全站'),
                  Tab(text: '好友'),
                  Tab(text: '本週'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardTab extends ConsumerWidget {
  final ProviderListenable<AsyncValue<List<LeaderboardEntry>>> provider;

  const _LeaderboardTab({required this.provider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(provider);
    final myRankAsync = ref.watch(myRankingProvider);

    return listAsync.when(
      data: (entries) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            myRankAsync.when(
              data: (myEntry) => myEntry != null
                  ? _buildMyRankSection(myEntry)
                  : const SizedBox.shrink(),
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const Text(
              'TOP ESCAPERS',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: Color(0xFFAA4B0A),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 96),
                itemCount: entries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) => _buildRankTile(entries[index]),
              ),
            ),
          ],
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('讀取排行榜失敗：$err')),
    );
  }

  Widget _buildMyRankSection(LeaderboardEntry myEntry) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'YOUR POSITION',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            color: Color(0xFFAA4B0A),
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 12),
        SurfaceTile(
          outlineStrong: true,
          child: Row(
            children: [
              _buildRankBadge(myEntry.rank, isMe: true),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '你目前的位置',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.text,
                      ),
                    ),
                    Text(
                      '持續結算就會往上爬。',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF8D4214),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${myEntry.totalEscapes}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFF7F1F),
                    ),
                  ),
                  const Text(
                    '逃脫次數',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF994004),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildRankTile(LeaderboardEntry entry) {
    return SurfaceTile(
      child: Row(
        children: [
          _buildRankBadge(entry.rank),
          const SizedBox(width: 16),
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFD98D5A),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.displayName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                  ),
                ),
                Text(
                  'Level ${entry.level}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8D4214),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${entry.totalEscapes}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color:
                      entry.rank <= 3 ? const Color(0xFFFF7F1F) : AppTheme.text,
                ),
              ),
              const Text(
                '逃脫次數',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF994004),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRankBadge(int rank, {bool isMe = false}) {
    var color = const Color(0xFFFFF2D6);
    var textColor = const Color(0xFF8C3B00);

    if (rank == 1) {
      color = const Color(0xFFFFD700);
      textColor = Colors.white;
    } else if (rank == 2) {
      color = const Color(0xFFC0C0C0);
      textColor = Colors.white;
    } else if (rank == 3) {
      color = const Color(0xFFCD7F32);
      textColor = Colors.white;
    } else if (isMe) {
      color = const Color(0xFFFF7F1F);
      textColor = Colors.white;
    }

    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          if (rank <= 3 || isMe)
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Text(
        '#$rank',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w900,
          color: textColor,
        ),
      ),
    );
  }
}
