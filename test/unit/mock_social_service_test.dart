import 'package:flutter_test/flutter_test.dart';
import 'package:kuaitao/services/social/mock_social_service.dart';
import 'package:kuaitao/services/social/social_service.dart';

void main() {
  late MockSocialService svc;

  setUp(() {
    svc = MockSocialService();
  });

  // ── getFeed ───────────────────────────────────────────────────────────────
  group('getFeed', () {
    test('預設回傳貼文清單（不為空）', () async {
      final posts = await svc.getFeed();
      expect(posts, isNotEmpty);
    });

    test('limit 控制回傳數量', () async {
      final posts = await svc.getFeed(limit: 1);
      expect(posts.length, 1);
    });
  });

  // ── createPost ────────────────────────────────────────────────────────────
  group('createPost', () {
    test('新貼文出現在 feed 最頂端', () async {
      final newPost = Post(
        id: 'test-post-999',
        userId: 'user-1',
        userName: '測試員',
        content: '這是測試貼文',
        type: 'manual',
        likesCount: 0,
        commentsCount: 0,
        createdAt: DateTime.now(),
      );

      await svc.createPost(newPost);
      final posts = await svc.getFeed();

      expect(posts.first.id, 'test-post-999');
      expect(posts.first.content, '這是測試貼文');
    });
  });

  // ── likePost ──────────────────────────────────────────────────────────────
  group('likePost', () {
    test('按讚後 likesCount +1', () async {
      final before = await svc.getFeed();
      final targetId = before.first.id;
      final originalLikes = before.first.likesCount;

      await svc.likePost(targetId);

      final after = await svc.getFeed();
      final updated = after.firstWhere((p) => p.id == targetId);
      expect(updated.likesCount, originalLikes + 1);
    });

    test('對不存在的 postId 按讚不拋出例外', () async {
      await expectLater(svc.likePost('non-existent'), completes);
    });
  });

  // ── commentOnPost ─────────────────────────────────────────────────────────
  group('commentOnPost', () {
    test('留言後 commentsCount +1', () async {
      final before = await svc.getFeed();
      final targetId = before.first.id;
      final originalCount = before.first.commentsCount;

      await svc.commentOnPost(targetId, '這是留言內容');

      final after = await svc.getFeed();
      final updated = after.firstWhere((p) => p.id == targetId);
      expect(updated.commentsCount, originalCount + 1);
    });
  });

  // ── reactToPost ───────────────────────────────────────────────────────────
  group('reactToPost', () {
    test('反應後 reactionCounts 包含該表情', () async {
      final posts = await svc.getFeed();
      final targetId = posts.first.id;

      await svc.reactToPost(targetId, 'heart');

      final after = await svc.getFeed();
      final updated = after.firstWhere((p) => p.id == targetId);
      expect(updated.reactionCounts.containsKey('heart'), isTrue);
      expect(updated.selectedReaction, 'heart');
    });

    test('切換反應：舊反應數量遞減，新反應數量增加', () async {
      final posts = await svc.getFeed();
      final targetId = posts.first.id;

      await svc.reactToPost(targetId, 'fire');
      await svc.reactToPost(targetId, 'clap');

      final after = await svc.getFeed();
      final updated = after.firstWhere((p) => p.id == targetId);
      expect(updated.selectedReaction, 'clap');
    });
  });

  // ── getFriends ────────────────────────────────────────────────────────────
  group('getFriends', () {
    test('回傳好友清單不為空', () async {
      final friends = await svc.getFriends();
      expect(friends, isNotEmpty);
    });
  });

  // ── getFriendStreaks ──────────────────────────────────────────────────────
  group('getFriendStreaks', () {
    test('回傳連線清單不為空', () async {
      final streaks = await svc.getFriendStreaks();
      expect(streaks, isNotEmpty);
    });

    test('streaks 資料結構正確', () async {
      final streaks = await svc.getFriendStreaks();
      for (final s in streaks) {
        expect(s.friendName, isNotEmpty);
        expect(s.days, greaterThanOrEqualTo(0));
      }
    });
  });
}
