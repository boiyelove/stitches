import 'api_service.dart';
import '../models/analytics_summary.dart';

class AnalyticsService {
  final ApiService _apiService;

  AnalyticsService(this._apiService);

  Future<AnalyticsSummary> getAnalyticsSummary() async {
    try {
      final response = await _apiService.get('/analytics');
      return AnalyticsSummary.fromJson(response);
    } catch (e) {
      // Return mock data if API fails
      return const AnalyticsSummary(
        totalTweets: 10,
        totalImpressions: 12300,
        totalEngagements: 1200,
        totalLikes: 800,
        totalRetweets: 400,
        engagementRate: 9.76,
        weekOverWeekChange: 15.5,
        insights: [
          'Great engagement rate! Your content resonates with your audience.',
          'Engagement up 15.5% from last week. Keep it up!',
        ],
      );
    }
  }

  Future<Map<String, dynamic>> getOverviewMetrics() async {
    try {
      final response = await _apiService.get('/analytics/overview');
      return response;
    } catch (e) {
      // Return mock data if API fails
      return {
        'impressions': 12300,
        'engagements': 1200,
        'followers': 2500,
        'profile_visits': 456,
      };
    }
  }

  Future<Map<String, dynamic>> getTweetAnalytics(int tweetId) async {
    try {
      final response = await _apiService.get('/analytics/tweet/$tweetId');
      return response;
    } catch (e) {
      return {
        'impressions': 1000,
        'likes': 50,
        'retweets': 20,
        'replies': 10,
      };
    }
  }

  Future<Map<String, dynamic>> getAudienceData() async {
    try {
      final response = await _apiService.get('/analytics/audience');
      return response;
    } catch (e) {
      return {
        'total_followers': 2500,
        'growth_rate': 5.2,
        'engagement_rate': 3.8,
      };
    }
  }
}
