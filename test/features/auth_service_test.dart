import 'package:flutter_test/flutter_test.dart';
import 'package:legal_village/features/auth/auth_service.dart';
import 'package:legal_village/models/user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  group('AuthService', () {
    late AuthService authService;

    setUp(() {
      authService = AuthService();
    });

    test('login sets current user', () async {
      final user = await authService.login('test@example.com', 'password');
      
      expect(user.email, 'test@example.com');
      expect(user.name, 'Test User');
      expect(authService.currentUser, isNotNull);
    });

    test('login with lawyer email sets lawyer role', () async {
      final user = await authService.login('lawyer@example.com', 'password');
      
      expect(user.role, UserRole.lawyer);
    });

    test('login with client email sets client role', () async {
      final user = await authService.login('client@example.com', 'password');
      
      expect(user.role, UserRole.client);
    });

    test('register creates new user', () async {
      final user = await authService.register(
        email: 'new@example.com',
        password: 'password',
        name: 'New User',
        role: UserRole.client,
      );
      
      expect(user.email, 'new@example.com');
      expect(user.name, 'New User');
      expect(user.role, UserRole.client);
    });

    test('logout clears current user', () async {
      await authService.login('test@example.com', 'password');
      await authService.logout();
      
      expect(authService.currentUser, isNull);
    });
  });
}
