import 'package:kuaitao/core/env/env_config.dart';
import 'package:kuaitao/services/record/mock_record_service.dart';
import 'package:kuaitao/services/record/record_service.dart';
import 'package:kuaitao/services/record/supabase_record_service.dart';
import 'package:kuaitao/services/social/leaderboard_service.dart';
import 'package:kuaitao/services/social/mock_leaderboard_service.dart';
import 'package:kuaitao/services/social/mock_social_service.dart';
import 'package:kuaitao/services/social/social_service.dart';
import 'package:kuaitao/services/social/supabase_leaderboard_service.dart';
import 'package:kuaitao/services/social/supabase_social_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'data_providers.g.dart';

@riverpod
RecordService recordService(RecordServiceRef ref) {
  if (EnvConfig.useMock) {
    return MockRecordService();
  } else {
    return SupabaseRecordService(Supabase.instance.client);
  }
}

@riverpod
SocialService socialService(SocialServiceRef ref) {
  if (EnvConfig.useMock) {
    return MockSocialService();
  } else {
    return SupabaseSocialService(Supabase.instance.client);
  }
}

@riverpod
LeaderboardService leaderboardService(LeaderboardServiceRef ref) {
  if (EnvConfig.useMock) {
    return MockLeaderboardService();
  } else {
    return SupabaseLeaderboardService(Supabase.instance.client);
  }
}
