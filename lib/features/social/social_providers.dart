import 'package:kuaitao/services/social/leaderboard_service.dart';
import 'package:kuaitao/services/social/social_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/data_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'social_providers.g.dart';

@riverpod
Future<List<Post>> socialFeed(SocialFeedRef ref) async {
  final authState = ref.watch(authStateProvider).value;
  if (authState?.email.contains('empty') == true) return [];
  return ref.watch(socialServiceProvider).getFeed();
}

@riverpod
Future<List<AppUser>> friends(FriendsRef ref) async {
  final authState = ref.watch(authStateProvider).value;
  if (authState?.email.contains('empty') == true) return [];
  return ref.watch(socialServiceProvider).getFriends();
}

@riverpod
Future<List<FriendStreak>> friendStreaks(FriendStreaksRef ref) async {
  final authState = ref.watch(authStateProvider).value;
  if (authState?.email.contains('empty') == true) return [];
  return ref.watch(socialServiceProvider).getFriendStreaks();
}

@riverpod
Future<List<LeaderboardEntry>> globalLeaderboard(GlobalLeaderboardRef ref) {
  return ref.watch(leaderboardServiceProvider).getGlobalRankings();
}

@riverpod
Future<List<LeaderboardEntry>> weeklyLeaderboard(WeeklyLeaderboardRef ref) {
  return ref.watch(leaderboardServiceProvider).getWeeklyRankings();
}

@riverpod
Future<List<LeaderboardEntry>> friendLeaderboard(FriendLeaderboardRef ref) {
  return ref.watch(leaderboardServiceProvider).getFriendRankings();
}

@riverpod
Future<LeaderboardEntry?> myRanking(MyRankingRef ref) {
  return ref.watch(leaderboardServiceProvider).getMyRanking();
}
