import 'package:kuaitao/shared/models/app_user.dart';

abstract class SocialService {
  Future<List<Post>> getFeed({int limit = 20, int offset = 0});
  Future<List<AppUser>> getFriends();
  Future<List<FriendStreak>> getFriendStreaks();
  Future<void> createPost(Post post);
  Future<void> likePost(String postId);
  Future<void> commentOnPost(String postId, String content);
  Future<void> reactToPost(String postId, String reaction);
}

class Post {
  final String id;
  final String userId;
  final String? userName;
  final String? userAvatar;
  final String content;
  final String type; // record_share, manual
  final int likesCount;
  final int commentsCount;
  final Map<String, int> reactionCounts;
  final String? selectedReaction;
  final DateTime createdAt;

  const Post({
    required this.id,
    required this.userId,
    this.userName,
    this.userAvatar,
    required this.content,
    required this.type,
    required this.likesCount,
    required this.commentsCount,
    this.reactionCounts = const <String, int>{},
    this.selectedReaction,
    required this.createdAt,
  });

  Post copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userAvatar,
    String? content,
    String? type,
    int? likesCount,
    int? commentsCount,
    Map<String, int>? reactionCounts,
    String? selectedReaction,
    DateTime? createdAt,
  }) {
    return Post(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      content: content ?? this.content,
      type: type ?? this.type,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      reactionCounts: reactionCounts ?? this.reactionCounts,
      selectedReaction: selectedReaction ?? this.selectedReaction,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FriendStreak {
  final String friendName;
  final int days;
  final bool needsNudge;
  final String subtitle;

  const FriendStreak({
    required this.friendName,
    required this.days,
    required this.needsNudge,
    required this.subtitle,
  });
}
