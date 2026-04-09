import 'package:kuaitao/shared/models/app_user.dart';

abstract class AuthService {
  Stream<AppUser?> get authStateChanges;
  
  Future<AppUser?> getCurrentUser();
  
  Future<AppUser?> loginWithEmail({
    required String email,
    required String password,
  });

  Future<AppUser?> registerWithEmail({
    required String email,
    required String password,
    String? displayName,
  });

  Future<AppUser?> loginWithGoogle();

  Future<AppUser?> loginWithApple();

  Future<void> logout();

  Future<void> forgotPassword(String email);

  Future<void> updatePassword(String newPassword);
  
  Future<void> deleteAccount();
}
