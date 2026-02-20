// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tweet_analytics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TweetAnalyticsImpl _$$TweetAnalyticsImplFromJson(Map<String, dynamic> json) =>
    _$TweetAnalyticsImpl(
      id: (json['id'] as num).toInt(),
      tweetId: (json['tweetId'] as num).toInt(),
      likes: (json['likes'] as num).toInt(),
      retweets: (json['retweets'] as num).toInt(),
      replies: (json['replies'] as num).toInt(),
      impressions: (json['impressions'] as num).toInt(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$TweetAnalyticsImplToJson(
        _$TweetAnalyticsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tweetId': instance.tweetId,
      'likes': instance.likes,
      'retweets': instance.retweets,
      'replies': instance.replies,
      'impressions': instance.impressions,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };
