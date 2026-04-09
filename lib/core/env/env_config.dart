import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  static bool? _runtimeUseMockOverride;

  static Future<void> init() async {
    // Try to load .env.local first, then fallback to .env
    try {
      await dotenv.load(fileName: '.env.local');
    } catch (_) {
      try {
        await dotenv.load(fileName: '.env');
      } catch (_) {
        // Fallback to empty if both files are missing
      }
    }
  }

  static String get appName => dotenv.get('APP_NAME', fallback: 'Kuaitao');
  static String get appEnv => dotenv.get('APP_ENV', fallback: 'development');
  static bool get useMock =>
      _runtimeUseMockOverride ??
      dotenv.get('APP_USE_MOCK', fallback: 'true').toLowerCase() == 'true';
  static String get apiBaseUrl => dotenv.get('API_BASE_URL', fallback: '');
  static String get supabaseUrl => dotenv.get('SUPABASE_URL', fallback: '');
  static String get supabaseAnonKey =>
      dotenv.get('SUPABASE_ANON_KEY', fallback: '');
  static String get googleWebClientId =>
      dotenv.get('GOOGLE_WEB_CLIENT_ID', fallback: '');
  static String get googleIosClientId =>
      dotenv.get('GOOGLE_IOS_CLIENT_ID', fallback: '');
  static String get googleAndroidClientId =>
      dotenv.get('GOOGLE_ANDROID_CLIENT_ID', fallback: '');
  static String get appleServiceId =>
      dotenv.get('APPLE_SERVICE_ID', fallback: '');
  static String get appleRedirectUri =>
      dotenv.get('APPLE_REDIRECT_URI', fallback: '');
  static String get sentryDsn => dotenv.get('SENTRY_DSN', fallback: '');

  static bool get hasSupabaseConfig =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;

  static void forceUseMock() {
    _runtimeUseMockOverride = true;
  }
}
