import '../models/user.dart';
import 'api_service.dart';

class UserService {
  final ApiService _apiService;

  UserService(this._apiService);

  Future<User> login(String email, String password) async {
    try {
      final response = await _apiService.post('/auth/login', data: {
        'email': email,
        'password': password,
      });
      final token = response.data['token'];
      _apiService.setAuthToken(token);
      return User.fromJson(response.data['user']);
    } catch (e) {
      throw 'Login failed: $e';
    }
  }

  Future<User> register(Map<String, dynamic> userData) async {
    try {
      final response = await _apiService.post('/auth/register', data: userData);
      final token = response.data['token'];
      _apiService.setAuthToken(token);
      return User.fromJson(response.data['user']);
    } catch (e) {
      throw 'Registration failed: $e';
    }
  }

  Future<User> getCurrentUser() async {
    try {
      final response = await _apiService.get('/users/me');
      return User.fromJson(response.data);
    } catch (e) {
      throw 'Failed to get user: $e';
    }
  }

  Future<User> updateUser(String id, Map<String, dynamic> userData) async {
    try {
      final response = await _apiService.put('/users/$id', data: userData);
      return User.fromJson(response.data);
    } catch (e) {
      throw 'Failed to update user: $e';
    }
  }

  Future<void> logout() async {
    try {
      await _apiService.post('/auth/logout');
      _apiService.clearAuthToken();
    } catch (e) {
      throw 'Logout failed: $e';
    }
  }
}
