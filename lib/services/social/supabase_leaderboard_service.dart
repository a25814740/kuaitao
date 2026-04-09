import 'package:kuaitao/services/social/leaderboard_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseLeaderboardService implements LeaderboardService {
  final SupabaseClient _client;

  SupabaseLeaderboardService(this._client);

  @override
  Future<List<LeaderboardEntry>> getGlobalRankings({int limit = 50}) async {
    final response = await _client
        .from('public_leaderboard')
        .select()
        .limit(limit);

    return (response as List).map((json) => _mapToEntry(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<List<LeaderboardEntry>> getWeeklyRankings({int limit = 50}) async {
    try {
      final response = await _client
          .from('weekly_leaderboard')
          .select()
          .limit(limit);

      return (response as List).map((json) => _mapToEntry(json as Map<String, dynamic>)).toList();
    } catch (e) {
      // Graceful fallback if the weekly_leaderboard view is not yet created
      print('Failed to fetch weekly leaderboard, falling back to global: $e');
      return getGlobalRankings(limit: limit);
    }
  }

  @override
  Future<List<LeaderboardEntry>> getFriendRankings() async {
    // Note: Friends logic requires a 'friends' table
    // Placeholder returning global for now
    return getGlobalRankings(limit: 10);
  }

  @override
  Future<LeaderboardEntry?> getMyRanking() async {
    final myId = _client.auth.currentUser?.id;
    if (myId == null) return null;

    final response = await _client
        .from('public_leaderboard')
        .select()
        .eq('id', myId)
        .maybeSingle(); // Use maybeSingle to return null if not found
    
    if (response == null) return null;
    return _mapToEntry(response);
  }

  LeaderboardEntry _mapToEntry(Map<String, dynamic> json) {
    return LeaderboardEntry(
      rank: json['rank'] as int? ?? 0,
      userId: json['id'] as String,
      displayName: json['display_name'] as String? ?? '精英陶跑者',
      avatarUrl: json['avatar_url'] as String?,
      totalEscapes: json['total_escapes'] as int? ?? 0,
      score: 0, // Placeholder
      level: json['level'] as int? ?? 1,
    );
  }
}
