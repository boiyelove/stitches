import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:auctioneer/services/auth_storage.dart';

void main() {
  group('AuthStorage', () {
    late AuthStorage authStorage;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      authStorage = AuthStorage();
    });

    test('should save and retrieve token', () async {
      const token = 'test_token_123';
      await authStorage.saveToken(token);

      final retrieved = await authStorage.getToken();
      expect(retrieved, token);
    });

    test('should return null when no token exists', () async {
      final token = await authStorage.getToken();
      expect(token, isNull);
    });

    test('should clear auth data', () async {
      const token = 'test_token_123';
      await authStorage.saveToken(token);
      await authStorage.clearAuth();

      final retrieved = await authStorage.getToken();
      expect(retrieved, isNull);
    });

    test('should check if user is authenticated', () async {
      expect(await authStorage.isAuthenticated(), false);

      await authStorage.saveToken('test_token');
      expect(await authStorage.isAuthenticated(), true);

      await authStorage.clearAuth();
      expect(await authStorage.isAuthenticated(), false);
    });
  });
}
