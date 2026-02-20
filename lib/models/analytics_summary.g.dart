// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalyticsSummaryImpl _$$AnalyticsSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalyticsSummaryImpl(
      totalTweets: (json['totalTweets'] as num).toInt(),
      totalImpressions: (json['totalImpressions'] as num).toInt(),
      totalEngagements: (json['totalEngagements'] as num).toInt(),
      totalLikes: (json['totalLikes'] as num).toInt(),
      totalRetweets: (json['totalRetweets'] as num).toInt(),
      engagementRate: (json['engagementRate'] as num).toDouble(),
      weekOverWeekChange: (json['weekOverWeekChange'] as num).toDouble(),
      insights:
          (json['insights'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$AnalyticsSummaryImplToJson(
        _$AnalyticsSummaryImpl instance) =>
    <String, dynamic>{
      'totalTweets': instance.totalTweets,
      'totalImpressions': instance.totalImpressions,
      'totalEngagements': instance.totalEngagements,
      'totalLikes': instance.totalLikes,
      'totalRetweets': instance.totalRetweets,
      'engagementRate': instance.engagementRate,
      'weekOverWeekChange': instance.weekOverWeekChange,
      'insights': instance.insights,
    };
