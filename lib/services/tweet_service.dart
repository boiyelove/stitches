import '../models/tweet.dart';
import 'api_service.dart';

class TweetService {
  final ApiService _apiService;

  TweetService(this._apiService);

  Future<List<Tweet>> getTweets({int? accountId}) async {
    final query = accountId != null ? '?account_id=$accountId' : '';
    final response = await _apiService.get('/tweets$query');
    return (response as List).map((json) => Tweet.fromJson(json)).toList();
  }

  Future<Tweet> getTweet(int id) async {
    final response = await _apiService.get('/tweets/$id');
    return Tweet.fromJson(response);
  }

  Future<Tweet> createTweet({
    required int accountId,
    required String content,
    DateTime? scheduledTime,
  }) async {
    final data = {
      'account_id': accountId,
      'content': content,
      if (scheduledTime != null) 'scheduled_time': scheduledTime.toIso8601String(),
    };
    final response = await _apiService.post('/tweets', data);
    return Tweet.fromJson(response);
  }

  Future<Tweet> updateTweet(int id, {
    String? content,
    DateTime? scheduledTime,
    String? status,
  }) async {
    final data = {
      if (content != null) 'content': content,
      if (scheduledTime != null) 'scheduled_time': scheduledTime.toIso8601String(),
      if (status != null) 'status': status,
    };
    final response = await _apiService.put('/tweets/$id', data);
    return Tweet.fromJson(response);
  }

  Future<void> deleteTweet(int id) async {
    await _apiService.delete('/tweets/$id');
  }
}
