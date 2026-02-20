import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const String _tokenKey = 'auth_token';
  static const String _tokenSecretKey = 'auth_token_secret';
  static const String _userIdKey = 'user_id';
  static const String _usernameKey = 'username';

  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<void> saveTwitterCredentials({
    required String authToken,
    required String authTokenSecret,
    required String userId,
    required String username,
  }) async {
    await _storage.write(key: _tokenKey, value: authToken);
    await _storage.write(key: _tokenSecretKey, value: authTokenSecret);
    await _storage.write(key: _userIdKey, value: userId);
    await _storage.write(key: _usernameKey, value: username);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<Map<String, String?>> getTwitterCredentials() async {
    return {
      'authToken': await _storage.read(key: _tokenKey),
      'authTokenSecret': await _storage.read(key: _tokenSecretKey),
      'userId': await _storage.read(key: _userIdKey),
      'username': await _storage.read(key: _usernameKey),
    };
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _tokenSecretKey);
    await _storage.delete(key: _userIdKey);
    await _storage.delete(key: _usernameKey);
  }

  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}

