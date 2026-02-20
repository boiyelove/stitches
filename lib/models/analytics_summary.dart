import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_summary.freezed.dart';
part 'analytics_summary.g.dart';

@freezed
class AnalyticsSummary with _$AnalyticsSummary {
  const factory AnalyticsSummary({
    required int totalTweets,
    required int totalImpressions,
    required int totalEngagements,
    required int totalLikes,
    required int totalRetweets,
    required double engagementRate,
    required double weekOverWeekChange,
    required List<String> insights,
  }) = _AnalyticsSummary;

  factory AnalyticsSummary.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsSummaryFromJson(json);
}
