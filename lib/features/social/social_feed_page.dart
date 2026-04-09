import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/features/social/social_providers.dart';
import 'package:kuaitao/services/social/social_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/data_providers.dart';
import 'package:share_plus/share_plus.dart';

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

    return RunnaoAppShell(
      appBar: _buildAppBar(context),
      child: feedAsync.when(
        data: (posts) => _buildBody(context, posts),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(
          115), // BUI Fix: Increase height to fit title/desc
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('SOCIAL WALL',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3,
                        color: Color(0xB3A94000))),
                const SizedBox(height: 4),
                Stack(
                  children: [
                    Text('好友社交牆',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF8F2F00),
                            letterSpacing: -1.0,
                            shadows: const [
                              Shadow(
                                  offset: Offset(3, 3),
                                  color: Color(0xFF8F2F00))
                            ])),
                    Text('好友社交牆',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: -1.0,
                            shadows: const [
                              Shadow(
                                  offset: Offset(2, 2),
                                  color: Color(0xFF8F2F00)),
                              Shadow(
                                  offset: Offset(-2, 2),
                                  color: Color(0xFF8F2F00)),
                              Shadow(
                                  offset: Offset(2, -2),
                                  color: Color(0xFF8F2F00)),
                              Shadow(
                                  offset: Offset(-2, -2),
                                  color: Color(0xFF8F2F00)),
                            ])),
                  ],
                ),
                const SizedBox(height: 4),
                const SizedBox(
                  width: 200,
                  child: Text('看看大家今天逃脫得如何？',
                      style: TextStyle(
                          fontSize: 12, color: Color(0xFF7A3208), height: 1.5)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, List<Post> posts) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        Consumer(builder: (context, ref, _) {
          final streaksAsync = ref.watch(friendStreaksProvider);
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
                  SizedBox(
                    height: 118,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: streaks.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) =>
                          _buildStreakCard(context, streaks[index]),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          );
        }),
        // FRIENDS BAR
        Consumer(builder: (context, ref, _) {
          final friendsAsync = ref.watch(friendsProvider);
          return friendsAsync.when(
            data: (friends) {
              return SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    if (friends.isEmpty)
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('還沒有加任何好友，立刻去發掘戰友吧！',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF8D4214))),
                      )
                    else
                      ...friends.map((f) => _buildFriendAvatar(f)),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('已送出交友邀請！(Mock功能)'),
                                backgroundColor: Color(0xFFE2611A)));
                      },
                      child: _buildFriendAvatar(const AppUser(
                          id: 'add', email: 'add', displayName: '➕')),
                    ),
                  ],
                ),
              );
            },
            loading: () => const SizedBox(
                height: 100, child: Center(child: CircularProgressIndicator())),
            error: (_, __) => const SizedBox.shrink(),
          );
        }),
        const SizedBox(height: 24),

        // POST COMPOSER
        SurfaceTile(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFFFFD0AC),
                    child: Text(
                        ref
                                .watch(authStateProvider)
                                .value
                                ?.displayName
                                ?.characters
                                .first ??
                            '我',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8D4214))),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _postController,
                      style: const TextStyle(
                          fontSize: 15, color: Color(0xFF5F1D00)),
                      decoration: const InputDecoration(
                        hintText: '分享你的逃脫瞬間...',
                        hintStyle:
                            TextStyle(color: Color(0x805C1D00), fontSize: 15),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      if (_postController.text.trim().isEmpty) return;
                      final user = ref.read(authStateProvider).value;
                      if (user == null) return;

                      final post = Post(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        userId: user.id,
                        userName: user.displayName ?? '使用者',
                        content: _postController.text.trim(),
                        type: 'manual',
                        likesCount: 0,
                        commentsCount: 0,
                        createdAt: DateTime.now(),
                      );

                      await ref.read(socialServiceProvider).createPost(post);
                      _postController.clear();
                      ref.invalidate(socialFeedProvider);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFFFF7F1F)),
                      child: const Icon(Icons.send_rounded,
                          color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _buildTag('#準時下班'),
                  _buildTag('#今日成就'),
                  _buildTag('#塊陶啊'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // FEED
        const Text('COMMUNITY FEED',
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFFAA4B0A),
                letterSpacing: 2)),
        const SizedBox(height: 12),
        if (posts.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
                child: Text('目前還沒有任何動態',
                    style: TextStyle(color: Color(0xFF8D4214)))),
          )
        else
          ...posts.map((post) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildFeedCard(context, post),
              )),
      ],
    );
  }

  Widget _buildFriendAvatar(AppUser friend) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFF7F1F), width: 2)),
            child: CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFFFFAF1),
              backgroundImage: friend.avatarUrl != null
                  ? NetworkImage(friend.avatarUrl!)
                  : null,
              child: friend.avatarUrl == null
                  ? Text(
                      friend.displayName?.isNotEmpty == true
                          ? friend.displayName![0]
                          : '友',
                      style: const TextStyle(
                          color: Color(0xFFD98D5A),
                          fontWeight: FontWeight.bold))
                  : null,
            ),
          ),
          const SizedBox(height: 4),
          Text(friend.displayName ?? '好友',
              style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8D4214))),
        ],
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: const Color(0xFFFFFAF1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0x33BF5515))),
      child: Text(text,
          style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF994004))),
    );
  }

  Widget _buildFeedCard(BuildContext context, Post post) {
    final dateFormat = DateFormat('HH:mm:ss');
    return SurfaceTile(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                  radius: 20, backgroundColor: Color(0xFFD98D5A)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.userName ?? '匿名陶跑者',
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.text)),
                    Text(dateFormat.format(post.createdAt),
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF8D4214))),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                    color: const Color(0xFFFFF2D6),
                    borderRadius: BorderRadius.circular(12)),
                child: Text(post.type == 'record_share' ? '成功逃脫' : '日常雜談',
                    style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF8C3B00))),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(post.content,
              style: const TextStyle(
                  fontSize: 15, height: 1.6, color: Color(0xFF5F1D00))),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _reactionOptions.map((reaction) {
              final count = post.reactionCounts[reaction.key] ?? 0;
              final isSelected = post.selectedReaction == reaction.key;
              return GestureDetector(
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
                    color: isSelected
                        ? const Color(0xFFFFE1C6)
                        : const Color(0xFFFFFAF1),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFFF7F1F)
                          : const Color(0x33BF5515),
                    ),
                  ),
                  child: Text(
                    '${reaction.emoji} $count',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSelected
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
              GestureDetector(
                onTap: () async {
                  await ref.read(socialServiceProvider).likePost(post.id);
                  ref.invalidate(socialFeedProvider);
                },
                child: _buildAction(Icons.favorite_rounded,
                    post.likesCount.toString(), const Color(0xFFFF5252)),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () async {
                  await ref
                      .read(socialServiceProvider)
                      .commentOnPost(post.id, 'mock comment');
                  ref.invalidate(socialFeedProvider);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('已發布留言！'),
                        backgroundColor: Color(0xFFE2611A)));
                  }
                },
                child: _buildAction(Icons.chat_bubble_rounded,
                    post.commentsCount.toString(), const Color(0xFFFF7F1F)),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () async {
                  await Share.share(
                    '${post.userName ?? '匿名陶跑者'} 在塊陶啊!! 分享：${post.content}',
                    subject: '塊陶啊!! 今日戰績',
                  );
                },
                child: const Icon(Icons.share_rounded,
                    size: 18, color: Color(0xFF9B4307)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String val, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(val,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8D4214))),
      ],
    );
  }

  Widget _buildStreakCard(BuildContext context, FriendStreak streak) {
    return SizedBox(
      width: 228,
      child: SurfaceTile(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  streak.friendName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                  ),
                ),
                Text(
                  '${streak.days} 天',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFFF7F1F),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              streak.subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF8D4214),
                height: 1.5,
              ),
            ),
            const Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  final text = streak.needsNudge
                      ? '快點下班打卡啦，我們的 shared streak 還差你一個。'
                      : '今天穩住，我們的 shared streak 快破紀錄了。';
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('已送出提醒：$text'),
                      backgroundColor: const Color(0xFFE2611A),
                    ),
                  );
                },
                icon: Icon(
                  streak.needsNudge
                      ? Icons.notifications_active
                      : Icons.local_fire_department,
                  size: 18,
                ),
                label: Text(streak.needsNudge ? '提醒他' : '一起衝'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _reactionOptions = [
    _ReactionOption('fire', '🔥'),
    _ReactionOption('clap', '👏'),
    _ReactionOption('run', '🏃'),
    _ReactionOption('hug', '🫶'),
  ];

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xE6FFF7EB),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x2EA33B00), width: 3),
        boxShadow: const [
          BoxShadow(
              color: Color(0x428A2D1A), offset: Offset(0, 16), blurRadius: 40)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavBtn('✨', '首頁', false, () => context.go('/home')),
          _buildNavBtn('🕒', '紀錄', false, () => context.go('/history')),
          _buildNavBtn('👥', '社交', true, () {}),
          _buildNavBtn('🏆', '排行', false, () => context.go('/leaderboard')),
          _buildNavBtn('🔥', '成就', false, () => context.go('/achievements')),
          _buildNavBtn('🙂', '我的', false, () => context.go('/profile')),
        ],
      ),
    );
  }

  Widget _buildNavBtn(
      String icon, String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 12, vertical: 5), // BUI Fix: Reduce vertical padding
        decoration: active
            ? BoxDecoration(
                color: const Color(0xFFFF7F1F),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                    BoxShadow(
                        color: Color(0x3DB74600),
                        offset: Offset(0, 8),
                        blurRadius: 18)
                  ])
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icon, style: const TextStyle(fontSize: 16)),
            Text(label,
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: active ? Colors.white : const Color(0xFF9B4307))),
          ],
        ),
      ),
    );
  }
}

class _ReactionOption {
  final String key;
  final String emoji;

  const _ReactionOption(this.key, this.emoji);
}
