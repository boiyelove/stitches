import '../models/user.dart';
import 'base_api.dart';

class AuthApi extends BaseApi {
  AuthApi(super.apiService);

  Future<User?> login(String email, String password) async {
    try {
      final response = await apiService.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final token = response.data['token'] as String;
        apiService.setToken(token);
        return User.fromJson(response.data['user'] as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<User?> register(String name, String email, String password) async {
    return post('/auth/register', {
      'name': name,
      'email': email,
      'password': password,
    }, (json) => User.fromJson(json['user'] as Map<String, dynamic>));
  }

  Future<void> logout() async {
    try {
      await apiService.post('/auth/logout');
      apiService.clearToken();
    } catch (e) {
      apiService.clearToken();
    }
  }

  Future<User?> getCurrentUser() => getSingle('/auth/me', User.fromJson);
}
