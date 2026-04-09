import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/features/social/social_providers.dart';
import 'package:kuaitao/services/social/social_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/data_providers.dart';

class SocialFeedPage extends ConsumerStatefulWidget {
  const SocialFeedPage({super.key});

  @override
  ConsumerState<SocialFeedPage> createState() => _SocialFeedPageState();
}

class _SocialFeedPageState extends ConsumerState<SocialFeedPage> {
  final _postController = TextEditingController();

  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(socialFeedProvider);
    final friendsAsync = ref.watch(friendsProvider);
    final streaksAsync = ref.watch(friendStreaksProvider);

    return RunnaoAppShell(
      appBar: AppPageHeader(
        eyebrow: 'SOCIAL WALL',
        title: '好友社交牆',
        subtitle: 'Shared streaks、好友列表與動態都集中在這裡。右上角固定放加好友入口。',
        trailing: IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('加好友流程待接後端 schema。')),
            );
          },
          icon: const Icon(
            Icons.person_add_alt_1_rounded,
            color: AppTheme.text,
          ),
        ),
      ),
      child: feedAsync.when(
        data: (posts) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
          children: [
            _buildSharedStreaks(streaksAsync),
            const SizedBox(height: 16),
            _buildFriendsSection(friendsAsync),
            const SizedBox(height: 16),
            _buildComposer(),
            const SizedBox(height: 16),
            const Text(
              'COMMUNITY FEED',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFFAA4B0A),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            if (posts.isEmpty)
              const SurfaceTile(
                child: Text(
                  '目前還沒有朋友動態，等第一筆分享出現，這裡就會熱鬧起來。',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8D4214)),
                ),
              )
            else
              ...posts.map(
                (post) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildFeedCard(context, post),
                ),
              ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('動態讀取失敗：$error')),
      ),
      bottomNavigationBar:
          const AppBottomNavBar(active: AppBottomNavItem.social),
    );
  }

  Widget _buildSharedStreaks(AsyncValue<List<FriendStreak>> streaksAsync) {
    return streaksAsync.when(
      data: (streaks) {
        if (streaks.isEmpty) {
          return const SizedBox.shrink();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SHARED STREAKS',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFFAA4B0A),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: streaks
                    .map(
                      (streak) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: SizedBox(
                          width: 240,
                          child: _buildStreakCard(streak),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _buildFriendsSection(AsyncValue<List<AppUser>> friendsAsync) {
    return friendsAsync.when(
      data: (friends) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '好友列表',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFFAA4B0A),
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          if (friends.isEmpty)
            const SurfaceTile(
              child: Text(
                '目前還沒有好友。等後端 schema 補齊後，右上角的加好友按鈕就會接上真正流程。',
                style: TextStyle(
                    fontSize: 14, color: Color(0xFF8D4214), height: 1.6),
              ),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: friends
                    .map(
                      (friend) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _buildFriendCard(friend),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _buildComposer() {
    final user = ref.watch(authStateProvider).value;
    final displayInitial = user?.displayName?.characters.first ?? '陶';

    return SurfaceTile(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFFFD0AC),
                child: Text(
                  displayInitial,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8D4214),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _postController,
                  decoration: const InputDecoration(
                    hintText: '分享一下你今天的塊陶心情...',
                    border: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                onPressed: _createPost,
                icon: const Icon(Icons.send_rounded),
                color: AppTheme.primaryOrange,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: const [
              _TagChip('#準時衝線'),
              _TagChip('#今天有逃'),
              _TagChip('#塊陶啊'),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _createPost() async {
    final user = ref.read(authStateProvider).value;
    if (user == null || _postController.text.trim().isEmpty) {
      return;
    }

    final post = Post(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: user.id,
      userName: user.displayName ?? '匿名塊陶者',
      content: _postController.text.trim(),
      type: 'manual',
      likesCount: 0,
      commentsCount: 0,
      createdAt: DateTime.now(),
    );

    await ref.read(socialServiceProvider).createPost(post);
    _postController.clear();
    ref.invalidate(socialFeedProvider);
  }

  Widget _buildFriendCard(AppUser friend) {
    return SurfaceTile(
      child: SizedBox(
        width: 150,
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFFFE5C6),
              child: Text(
                friend.displayName?.characters.first ?? '友',
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF9B4307),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                friend.displayName ?? '未命名好友',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.text,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedCard(BuildContext context, Post post) {
    return SurfaceTile(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFFD98D5A),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.userName ?? '匿名塊陶者',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.text,
                      ),
                    ),
                    Text(
                      DateFormat('MM/dd HH:mm').format(post.createdAt),
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF8D4214)),
                    ),
                  ],
                ),
              ),
              _buildTypeBadge(post.type),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            post.content,
            style: const TextStyle(
                fontSize: 15, height: 1.6, color: Color(0xFF5F1D00)),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _reactionOptions.map((reaction) {
              final count = post.reactionCounts[reaction.key] ?? 0;
              final selected = post.selectedReaction == reaction.key;
              return InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () async {
                  await ref
                      .read(socialServiceProvider)
                      .reactToPost(post.id, reaction.key);
                  ref.invalidate(socialFeedProvider);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFFFFE1C6)
                        : const Color(0xFFFFFAF1),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: selected
                          ? AppTheme.primaryOrange
                          : const Color(0x33BF5515),
                    ),
                  ),
                  child: Text(
                    '${reaction.emoji} $count',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: selected
                          ? const Color(0xFF8C3B00)
                          : const Color(0xFF8D4214),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _FeedAction(
                icon: Icons.favorite_rounded,
                label: '${post.likesCount}',
                color: const Color(0xFFFF5252),
                onTap: () async {
                  await ref.read(socialServiceProvider).likePost(post.id);
                  ref.invalidate(socialFeedProvider);
                },
              ),
              const SizedBox(width: 16),
              _FeedAction(
                icon: Icons.chat_bubble_rounded,
                label: '${post.commentsCount}',
                color: AppTheme.primaryOrange,
                onTap: () async {
                  await ref
                      .read(socialServiceProvider)
                      .commentOnPost(post.id, 'mock comment');
                  ref.invalidate(socialFeedProvider);
                  if (!context.mounted) {
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('留言功能目前先用 mock comment 佔位。')),
                  );
                },
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  Share.share(
                    '${post.userName ?? '匿名塊陶者'}：${post.content}',
                    subject: '塊陶啊!! 社交牆分享',
                  );
                },
                icon: const Icon(Icons.share_rounded),
                color: const Color(0xFF9B4307),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTypeBadge(String type) {
    final label = type == 'record_share' ? '戰績分享' : '動態';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2D6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
          color: Color(0xFF8C3B00),
        ),
      ),
    );
  }

  Widget _buildStreakCard(FriendStreak streak) {
    return SurfaceTile(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  streak.friendName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                  ),
                ),
              ),
              Text(
                '${streak.days} 天',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.primaryOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            streak.subtitle,
            style: const TextStyle(
                fontSize: 12, color: Color(0xFF8D4214), height: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            streak.needsNudge ? '今天還沒打卡，適合去敲一下。' : '連勝進行中，保持這個節奏。',
            style: const TextStyle(fontSize: 12, color: Color(0xFF9B4900)),
          ),
        ],
      ),
    );
  }

  static const _reactionOptions = [
    _ReactionOption('fire', '🔥'),
    _ReactionOption('clap', '👏'),
    _ReactionOption('run', '🏃'),
    _ReactionOption('hug', '🫶'),
  ];
}

class _FeedAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _FeedAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8D4214),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReactionOption {
  final String key;
  final String emoji;

  const _ReactionOption(this.key, this.emoji);
}

class _TagChip extends StatelessWidget {
  final String label;

  const _TagChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x33BF5515)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF994004),
        ),
      ),
    );
  }
}
