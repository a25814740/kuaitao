import 'package:kuaitao/services/auth/auth_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class SupabaseAuthService implements AuthService {
  final supabase.SupabaseClient _client;

  SupabaseAuthService(this._client);

  @override
  Stream<AppUser?> get authStateChanges => _client.auth.onAuthStateChange.map((event) {
        final session = event.session;
        return _mapToAppUser(session?.user);
      });

  @override
  Future<AppUser?> getCurrentUser() async {
    final user = _client.auth.currentUser;
    return _mapToAppUser(user);
  }

  @override
  Future<AppUser?> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return _mapToAppUser(response.user);
    } on supabase.AuthException catch (e) {
      print('Supabase Login Error: [${e.statusCode}] ${e.message}');
      rethrow;
    } catch (e) {
      print('Supabase Login Unknown Error: $e');
      rethrow;
    }
  }

  @override
  Future<AppUser?> registerWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'display_name': displayName},
      );
      return _mapToAppUser(response.user);
    } on supabase.AuthException catch (e) {
      print('Supabase Registration Error: [${e.statusCode}] ${e.message}');
      rethrow;
    } catch (e) {
      print('Supabase Registration Unknown Error: $e');
      rethrow;
    }
  }

  @override
  Future<AppUser?> loginWithGoogle() async {
    // Note: Google login usually requires native implementation
    // This is the trigger point for supabase_flutter
    await _client.auth.signInWithOAuth(supabase.OAuthProvider.google);
    return null; // Navigation will be handled by authStateChanges
  }

  @override
  Future<AppUser?> loginWithApple() async {
    await _client.auth.signInWithOAuth(supabase.OAuthProvider.apple);
    return null;
  }

  @override
  Future<void> logout() async {
    await _client.auth.signOut();
  }

  @override
  Future<void> forgotPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    await _client.auth.updateUser(supabase.UserAttributes(password: newPassword));
  }

  @override
  Future<void> deleteAccount() async {
    // Supabase usually requires an edge function or administrative API for deletion
    // Stub implementation
  }

  AppUser? _mapToAppUser(supabase.User? user) {
    if (user == null) return null;
    return AppUser(
      id: user.id,
      email: user.email ?? '',
      displayName: user.userMetadata?['display_name'] as String?,
      avatarUrl: user.userMetadata?['avatar_url'] as String?,
      authProvider: user.appMetadata['provider'] as String? ?? 'email',
      // We safely parse these if they are present in metadata, otherwise defaults apply
      level: user.userMetadata?['level'] as int? ?? 1,
      xp: user.userMetadata?['xp'] as int? ?? 0,
      totalEscapes: user.userMetadata?['total_escapes'] as int? ?? 0,
    );
  }
}
