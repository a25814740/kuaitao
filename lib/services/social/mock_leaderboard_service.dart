import 'package:kuaitao/services/social/leaderboard_service.dart';

class MockLeaderboardService implements LeaderboardService {
  @override
  Future<List<LeaderboardEntry>> getGlobalRankings({int limit = 50}) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return List.generate(limit, (index) => LeaderboardEntry(
      rank: index + 1,
      userId: '$index',
      displayName: '陶跑專家 ${index + 1}',
      avatarUrl: '',
      totalEscapes: 100 - index,
      score: 1000 - index * 10,
      level: 15 - (index / 5).floor(),
    ));
  }

  @override
  Future<List<LeaderboardEntry>> getWeeklyRankings({int limit = 50}) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return List.generate(10, (index) => LeaderboardEntry(
      rank: index + 1,
      userId: 'w$index',
      displayName: '本週之星 ${index + 1}',
      avatarUrl: '',
      totalEscapes: 5 - (index / 2).floor(),
      score: 500 - index * 10,
      level: 10 - (index / 3).floor(),
    ));
  }

  @override
  Future<List<LeaderboardEntry>> getFriendRankings() async {
    return [
      const LeaderboardEntry(rank: 1, userId: '2', displayName: '阿明', totalEscapes: 45, score: 950, level: 12),
      const LeaderboardEntry(rank: 2, userId: '3', displayName: '小華', totalEscapes: 32, score: 820, level: 10),
    ];
  }

  @override
  Future<LeaderboardEntry?> getMyRanking() async {
    return const LeaderboardEntry(rank: 42, userId: '1', displayName: '我的排名', totalEscapes: 22, score: 550, level: 8);
  }
}
