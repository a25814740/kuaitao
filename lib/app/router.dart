import 'package:go_router/go_router.dart';
import 'package:kuaitao/features/auth/forgot_password_page.dart';
import 'package:kuaitao/features/auth/login_page.dart';
import 'package:kuaitao/features/auth/register_page.dart';
import 'package:kuaitao/features/gamification/achievements_page.dart';
import 'package:kuaitao/features/home/home_page.dart';
import 'package:kuaitao/features/onboarding/onboarding_page.dart';
import 'package:kuaitao/features/onboarding/splash_page.dart';
import 'package:kuaitao/features/onboarding/welcome_page.dart';
import 'package:kuaitao/features/profile/profile_page.dart';
import 'package:kuaitao/features/records/history_page.dart';
import 'package:kuaitao/features/settings/account_security_page.dart';
import 'package:kuaitao/features/settings/legal_page.dart';
import 'package:kuaitao/features/settings/notification_settings_page.dart';
import 'package:kuaitao/features/settings/settings_page.dart';
import 'package:kuaitao/features/social/leaderboard_page.dart';
import 'package:kuaitao/features/social/social_feed_page.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      // Avoid redirect churn while the session is still restoring.
      if (authState.isLoading) {
        return null;
      }

      final isLoggedIn = authState.value != null;
      final isSplash = state.matchedLocation == '/splash';
      final isAuthPath = state.matchedLocation.startsWith('/login') ||
          state.matchedLocation.startsWith('/register') ||
          state.matchedLocation.startsWith('/forgot-password') ||
          state.matchedLocation.startsWith('/welcome');
      final isOnboarding = state.matchedLocation == '/onboarding';

      if (isLoggedIn && (isAuthPath || isOnboarding || isSplash)) {
        return '/home';
      }

      if (!isLoggedIn && !isAuthPath && !isOnboarding && !isSplash) {
        return '/welcome';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const HistoryPage(),
      ),
      GoRoute(
        path: '/leaderboard',
        builder: (context, state) => const LeaderboardPage(),
      ),
      GoRoute(
        path: '/feeds',
        builder: (context, state) => const SocialFeedPage(),
      ),
      GoRoute(
        path: '/achievements',
        builder: (context, state) => const AchievementsPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/settings/security',
        builder: (context, state) => const AccountSecurityPage(),
      ),
      GoRoute(
        path: '/settings/notifications',
        builder: (context, state) => const NotificationSettingsPage(),
      ),
      GoRoute(
        path: '/legal/:type',
        builder: (context, state) {
          final type = state.pathParameters['type'] ?? 'terms';
          return LegalPage(
            title: type == 'terms' ? '服務條款' : '隱私權政策',
            content: 'This is the $type content placeholder.',
          );
        },
      ),
    ],
  );
}
