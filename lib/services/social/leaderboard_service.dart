abstract class LeaderboardService {
  Future<List<LeaderboardEntry>> getGlobalRankings({int limit = 50});
  Future<List<LeaderboardEntry>> getWeeklyRankings({int limit = 50});
  Future<List<LeaderboardEntry>> getFriendRankings();
  Future<LeaderboardEntry?> getMyRanking();
}

class LeaderboardEntry {

  const LeaderboardEntry({
    required this.rank,
    required this.userId,
    required this.displayName,
    this.avatarUrl,
    required this.totalEscapes,
    required this.score,
    required this.level,
  });
  final int rank;
  final String userId;
  final String displayName;
  final String? avatarUrl;
  final int totalEscapes;
  final int score;
  final int level;
}
