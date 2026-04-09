import 'package:kuaitao/services/social/social_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';

class MockSocialService implements SocialService {
  final List<Post> _posts = [
    Post(
      id: '1',
      userId: '2',
      userName: '阿明',
      userAvatar: '',
      content: '今天提前 5 分鐘下班，爽！',
      type: 'record_share',
      likesCount: 12,
      commentsCount: 3,
      reactionCounts: {'fire': 5, 'clap': 4, 'run': 2},
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Post(
      id: '2',
      userId: '3',
      userName: '小華',
      userAvatar: '',
      content: '又加班了，救命...',
      type: 'manual',
      likesCount: 5,
      commentsCount: 8,
      reactionCounts: {'hug': 3, 'fire': 1},
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  final List<AppUser> _friends = [
    const AppUser(
        id: '2',
        email: 'amin@example.com',
        displayName: '阿明',
        level: 12,
        xp: 1240,
        totalEscapes: 45),
    const AppUser(
        id: '3',
        email: 'xiaohua@example.com',
        displayName: '小華',
        level: 10,
        xp: 500,
        totalEscapes: 32),
  ];

  final List<FriendStreak> _streaks = const [
    FriendStreak(
      friendName: '阿明',
      days: 6,
      needsNudge: false,
      subtitle: '再一天就達成一週準時下班',
    ),
    FriendStreak(
      friendName: '小華',
      days: 2,
      needsNudge: true,
      subtitle: '今天還沒打卡，推他一把',
    ),
  ];

  @override
  Future<List<Post>> getFeed({int limit = 20, int offset = 0}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _posts.skip(offset).take(limit).toList();
  }

  @override
  Future<List<AppUser>> getFriends() async {
    return List.from(_friends);
  }

  @override
  Future<List<FriendStreak>> getFriendStreaks() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List.from(_streaks);
  }

  @override
  Future<void> createPost(Post post) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _posts.insert(0, post);
  }

  @override
  Future<void> likePost(String postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final old = _posts[index];
      _posts[index] = old.copyWith(likesCount: old.likesCount + 1);
    }
  }

  @override
  Future<void> commentOnPost(String postId, String content) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final old = _posts[index];
      _posts[index] = old.copyWith(commentsCount: old.commentsCount + 1);
    }
  }

  @override
  Future<void> reactToPost(String postId, String reaction) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final index = _posts.indexWhere((post) => post.id == postId);
    if (index == -1) {
      return;
    }

    final old = _posts[index];
    final nextReactions = Map<String, int>.from(old.reactionCounts);
    if (old.selectedReaction != null &&
        nextReactions.containsKey(old.selectedReaction)) {
      nextReactions[old.selectedReaction!] =
          (nextReactions[old.selectedReaction!] ?? 1) - 1;
      if ((nextReactions[old.selectedReaction!] ?? 0) <= 0) {
        nextReactions.remove(old.selectedReaction);
      }
    }

    nextReactions[reaction] = (nextReactions[reaction] ?? 0) + 1;
    _posts[index] = old.copyWith(
      reactionCounts: nextReactions,
      selectedReaction: reaction,
    );
  }
}
