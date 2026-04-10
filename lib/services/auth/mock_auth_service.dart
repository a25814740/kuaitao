import 'dart:async';
import 'package:kuaitao/services/auth/auth_service.dart';
import 'package:kuaitao/shared/models/app_user.dart';

class MockAuthService implements AuthService {
  final _controller = StreamController<AppUser?>.broadcast();
  AppUser? _currentUser;

  @override
  Stream<AppUser?> get authStateChanges async* {
    yield _currentUser;
    yield* _controller.stream;
  }

  @override
  Future<AppUser?> getCurrentUser() async => _currentUser;

  @override
  Future<AppUser?> loginWithEmail({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email.contains('empty')) {
      _currentUser = AppUser(
        id: 'mock-empty-123',
        email: email,
        displayName: 'Empty User',
        authProvider: 'email',
        level: 1,
        xp: 0,
        totalEscapes: 0,
      );
    } else {
      _currentUser = AppUser(
        id: 'mock-user-123',
        email: email,
        displayName: 'Mock User',
        authProvider: 'email',
        level: 12,
        xp: 1240,
        totalEscapes: 48,
      );
    }
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<AppUser?> registerWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = AppUser(
      id: 'mock-user-123',
      email: email,
      displayName: displayName ?? 'New Mock User',
      authProvider: 'email',
    );
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<AppUser?> loginWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = const AppUser(
      id: 'google-user-456',
      email: 'mock-google@example.com',
      displayName: 'Google Mock',
      authProvider: 'google',
    );
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<AppUser?> loginWithApple() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = const AppUser(
      id: 'apple-user-789',
      email: 'mock-apple@example.com',
      displayName: 'Apple Mock',
      authProvider: 'apple',
    );
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    _controller.add(null);
  }

  @override
  Future<void> forgotPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<void> deleteAccount() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    _controller.add(null);
  }
}
