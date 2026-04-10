import 'package:kuaitao/services/social/social_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseSocialService implements SocialService {

  SupabaseSocialService(this._client);
  final SupabaseClient _client;

  @override
  Future<List<Post>> getFeed({int limit = 20, int offset = 0}) async {
    final response = await _client
        .from('posts')
        .select('*, profiles(id, display_name, avatar_url)')
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    return (response as List)
        .map((json) => _mapToPost(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<AppUser>> getFriends() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      return [];
    }

    // TODO: REQUIRED_INPUT - This requires a `friendships` table in Supabase
    // with columns: user_id (UUID), friend_id (UUID)
    // and an enforced RLS policy.
    try {
      final response = await _client
          .from('friendships')
          .select('profiles!friendships_friend_id_fkey(*)')
          .eq('user_id', userId)
          .limit(50);

      if (response == null) return [];

      return (response as List).map((row) {
        final profile = row['profiles'] as Map<String, dynamic>;
        return AppUser.fromMap(profile);
      }).toList();
    } catch (_) {
      // Return empty list gracefully if schema is not yet deployed
      return [];
    }
  }

  @override
  Future<List<FriendStreak>> getFriendStreaks() async {
    try {
      final response = await _client
          .from('friend_streaks')
          .select('friend_name, days, needs_nudge, subtitle')
          .limit(10);

      return (response as List)
          .map(
            (json) => FriendStreak(
              friendName: json['friend_name'] as String,
              days: json['days'] as int? ?? 0,
              needsNudge: json['needs_nudge'] as bool? ?? false,
              subtitle: json['subtitle'] as String? ?? '',
            ),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> createPost(Post post) async {
    await _client.from('posts').insert({
      'user_id': post.userId,
      'content': post.content,
      'type': post.type,
      'record_id': null, // Optional for manual posts
    });
  }

  @override
  Future<void> likePost(String postId) async {
    // Atomic increment usually requires an RPC or trigger
    await _client.rpc<void>('increment_likes', params: {'pid': postId});
  }

  @override
  Future<void> commentOnPost(String postId, String content) async {
    await _client.from('comments').insert({
      'post_id': postId,
      'content': content,
      'user_id': _client.auth.currentUser?.id,
    });
  }

  @override
  Future<void> reactToPost(String postId, String reaction) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      return;
    }

    await _client.from('post_reactions').upsert({
      'post_id': postId,
      'user_id': userId,
      'reaction': reaction,
    });
  }

  Post _mapToPost(Map<String, dynamic> json) {
    final profile = json['profiles'];
    return Post(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      userName: profile?['display_name'] as String?,
      userAvatar: profile?['avatar_url'] as String?,
      content: json['content'] as String,
      type: json['type'] as String,
      likesCount: json['likes_count'] as int? ?? 0,
      commentsCount: json['comments_count'] as int? ?? 0,
      reactionCounts: Map<String, int>.from(
        (json['reaction_counts'] as Map<String, dynamic>? ?? const {})
            .map((key, value) => MapEntry(key, value as int)),
      ),
      selectedReaction: json['selected_reaction'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
