import 'package:kuaitao/core/env/env_config.dart';
import 'package:kuaitao/services/auth/auth_service.dart';
import 'package:kuaitao/services/auth/mock_auth_service.dart';
import 'package:kuaitao/services/auth/supabase_auth_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_providers.g.dart';

@riverpod
AuthService authService(AuthServiceRef ref) {
  if (EnvConfig.useMock) {
    return MockAuthService();
  }

  return SupabaseAuthService(Supabase.instance.client);
}

@riverpod
Stream<AppUser?> authState(AuthStateRef ref) {
  final authService = ref.watch(authServiceProvider);
  return authService.authStateChanges;
}

@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {}

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authServiceProvider).loginWithEmail(
            email: email,
            password: password,
          ),
    );
  }

  Future<void> register(
    String email,
    String password, {
    String? displayName,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authServiceProvider).registerWithEmail(
            email: email,
            password: password,
            displayName: displayName,
          ),
    );
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    state =
        await AsyncValue.guard(() => ref.read(authServiceProvider).logout());
  }

  Future<void> updatePassword(String newPassword) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authServiceProvider).updatePassword(newPassword),
    );
  }

  Future<void> forgotPassword(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authServiceProvider).forgotPassword(email),
    );
  }
}
