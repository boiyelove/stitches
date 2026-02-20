import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'service_providers.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  Future<bool> build() async {
    final authService = ref.watch(authServiceProvider);
    return await authService.isAuthenticated();
  }

  Future<void> loginWithTwitter() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final twitterAuthService = ref.read(twitterAuthServiceProvider);
      final authService = ref.read(authServiceProvider);
      
      final credentials = await twitterAuthService.signInWithTwitter();
      
      if (credentials != null) {
        await authService.saveTwitterCredentials(
          authToken: credentials['authToken']!,
          authTokenSecret: credentials['authTokenSecret']!,
          userId: credentials['userId']!,
          username: credentials['username']!,
        );
        return true;
      }
      return false;
    });
  }

  Future<void> login(String token) async {
    final authService = ref.read(authServiceProvider);
    await authService.saveToken(token);
    state = const AsyncValue.data(true);
  }

  Future<void> loginManually({
    required String username,
    required String handle,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final authService = ref.read(authServiceProvider);
      
      await authService.saveTwitterCredentials(
        authToken: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
        authTokenSecret: 'mock_secret',
        userId: DateTime.now().millisecondsSinceEpoch.toString(),
        username: username,
      );
      
      return true;
    });
  }

  Future<void> logout() async {
    final authService = ref.read(authServiceProvider);
    await authService.deleteToken();
    ref.invalidate(authServiceProvider);
    state = const AsyncValue.data(false);
  }
}
