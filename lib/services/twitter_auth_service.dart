import 'package:twitter_login/twitter_login.dart';
import '../config/app_config.dart';

class TwitterAuthService {
  Future<Map<String, String>?> signInWithTwitter() async {
    final twitterLogin = TwitterLogin(
      apiKey: AppConfig.twitterApiKey,
      apiSecretKey: AppConfig.twitterApiSecret,
      redirectURI: AppConfig.twitterRedirectUri,
    );

    try {
      final authResult = await twitterLogin.login();

      switch (authResult.status) {
        case TwitterLoginStatus.loggedIn:
          return {
            'authToken': authResult.authToken ?? '',
            'authTokenSecret': authResult.authTokenSecret ?? '',
            'userId': authResult.user?.id.toString() ?? '',
            'username': authResult.user?.screenName ?? '',
          };
        case TwitterLoginStatus.cancelledByUser:
          throw Exception('Login cancelled by user');
        case TwitterLoginStatus.error:
          throw Exception('Login error: ${authResult.errorMessage}');
        default:
          throw Exception('Unknown login status');
      }
    } catch (e) {
      throw Exception('Twitter login failed: $e');
    }
  }

  Future<void> signOut() async {
    // Twitter logout is handled by clearing local tokens
  }
}
