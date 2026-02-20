import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'service_providers.dart';
import '../models/analytics_summary.dart';

part 'analytics_provider.g.dart';

@riverpod
class AnalyticsSummaryProvider extends _$AnalyticsSummaryProvider {
  @override
  Future<AnalyticsSummary> build() async {
    final analyticsService = ref.watch(analyticsServiceProvider);
    return await analyticsService.getAnalyticsSummary();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final analyticsService = ref.read(analyticsServiceProvider);
      return await analyticsService.getAnalyticsSummary();
    });
  }
}

@riverpod
class Analytics extends _$Analytics {
  @override
  Future<Map<String, dynamic>> build() async {
    final analyticsService = ref.watch(analyticsServiceProvider);
    return await analyticsService.getOverviewMetrics();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final analyticsService = ref.read(analyticsServiceProvider);
      return await analyticsService.getOverviewMetrics();
    });
  }
}

@riverpod
Future<Map<String, dynamic>> tweetAnalytics(
  Ref ref,
  int tweetId,
) async {
  final analyticsService = ref.watch(analyticsServiceProvider);
  return await analyticsService.getTweetAnalytics(tweetId);
}

@riverpod
Future<Map<String, dynamic>> audienceData(Ref ref) async {
  final analyticsService = ref.watch(analyticsServiceProvider);
  return await analyticsService.getAudienceData();
}
