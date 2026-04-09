import 'package:flutter_test/flutter_test.dart';
import 'package:kuaitao/services/auth/mock_auth_service.dart';

void main() {
  late MockAuthService mockAuthService;

  setUp(() {
    mockAuthService = MockAuthService();
  });

  group('MockAuthService Tests', () {
    test('loginWithEmail should return a user and update auth state', () async {
      final user = await mockAuthService.loginWithEmail(
        email: 'test@example.com',
        password: 'password123',
      );

      expect(user, isNotNull);
      expect(user?.email, 'test@example.com');
      expect(user?.id, 'mock-user-123');

      final currentUser = await mockAuthService.getCurrentUser();
      expect(currentUser, user);
    });

    test('logout should clear current user and auth state', () async {
      await mockAuthService.loginWithEmail(
        email: 'test@example.com',
        password: 'password123',
      );

      await mockAuthService.logout();

      final currentUser = await mockAuthService.getCurrentUser();
      expect(currentUser, isNull);
    });

    test('loginWithGoogle should return a google mock user', () async {
      final user = await mockAuthService.loginWithGoogle();

      expect(user?.authProvider, 'google');
      expect(user?.email, 'mock-google@example.com');
    });

    test('forgotPassword should complete without throwing', () async {
      await expectLater(
        mockAuthService.forgotPassword('test@example.com'),
        completes,
      );
    });
  });
}
