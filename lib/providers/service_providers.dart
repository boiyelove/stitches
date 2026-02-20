import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../services/tweet_service.dart';
import '../services/auth_service.dart';
import '../services/analytics_service.dart';
import '../services/twitter_auth_service.dart';

part 'service_providers.g.dart';

@riverpod
ApiService apiService(Ref ref) {
  return ApiService();
}

@riverpod
TweetService tweetService(Ref ref) {
  final apiService = ref.watch(apiServiceProvider);
  return TweetService(apiService);
}

@riverpod
AuthService authService(Ref ref) {
  return AuthService();
}

@riverpod
AnalyticsService analyticsService(Ref ref) {
  final apiService = ref.watch(apiServiceProvider);
  return AnalyticsService(apiService);
}

@riverpod
TwitterAuthService twitterAuthService(Ref ref) {
  return TwitterAuthService();
}
