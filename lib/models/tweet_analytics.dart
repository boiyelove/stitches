import 'package:freezed_annotation/freezed_annotation.dart';

part 'tweet_analytics.freezed.dart';
part 'tweet_analytics.g.dart';

@freezed
class TweetAnalytics with _$TweetAnalytics {
  const factory TweetAnalytics({
    required int id,
    required int tweetId,
    required int likes,
    required int retweets,
    required int replies,
    required int impressions,
    required DateTime lastUpdated,
  }) = _TweetAnalytics;

  factory TweetAnalytics.fromJson(Map<String, dynamic> json) =>
      _$TweetAnalyticsFromJson(json);
}
