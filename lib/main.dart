import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/app/app.dart';
import 'package:kuaitao/core/env/env_config.dart';
import 'package:kuaitao/core/storage/shared_prefs.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('zh_TW', null);

  // Load environment variables.
  try {
    await EnvConfig.init();
  } catch (e) {
    debugPrint('Warning: Could not load env files: $e');
  }

  await SharedPrefs.init();

  // Initialize Supabase only when the runtime is configured for live mode.
  if (!EnvConfig.useMock) {
    if (!EnvConfig.hasSupabaseConfig) {
      debugPrint(
        'Warning: Supabase config is incomplete. Falling back to mock mode.',
      );
      EnvConfig.forceUseMock();
    }

    try {
      if (!EnvConfig.useMock) {
        await Supabase.initialize(
          url: EnvConfig.supabaseUrl,
          anonKey: EnvConfig.supabaseAnonKey,
        );
      }
    } catch (e) {
      debugPrint(
        'Warning: Supabase initialization failed: $e. Falling back to mock mode.',
      );
      EnvConfig.forceUseMock();
    }
  }

  runApp(
    const ProviderScope(
      child: KuaitaoApp(),
    ),
  );
}
