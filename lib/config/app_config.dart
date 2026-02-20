import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? 'http://localhost:8001/api';
  static String get twitterApiKey => dotenv.env['TWITTER_API_KEY'] ?? '';
  static String get twitterApiSecret => dotenv.env['TWITTER_API_SECRET'] ?? '';
  static String get twitterRedirectUri => dotenv.env['TWITTER_REDIRECT_URI'] ?? 'tweetpro://';
}
