import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/tweet.dart';
import 'service_providers.dart';

part 'tweet_provider.g.dart';

@riverpod
class Tweets extends _$Tweets {
  @override
  Future<List<Tweet>> build({int? accountId}) async {
    final tweetService = ref.watch(tweetServiceProvider);
    return await tweetService.getTweets(accountId: accountId);
  }

  Future<void> createTweet({
    required int accountId,
    required String content,
    DateTime? scheduledTime,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final tweetService = ref.read(tweetServiceProvider);
      await tweetService.createTweet(
        accountId: accountId,
        content: content,
        scheduledTime: scheduledTime,
      );
      return await tweetService.getTweets(accountId: accountId);
    });
  }

  Future<void> updateTweet(int id, {
    String? content,
    DateTime? scheduledTime,
    String? status,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final tweetService = ref.read(tweetServiceProvider);
      await tweetService.updateTweet(
        id,
        content: content,
        scheduledTime: scheduledTime,
        status: status,
      );
      return await tweetService.getTweets();
    });
  }

  Future<void> deleteTweet(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final tweetService = ref.read(tweetServiceProvider);
      await tweetService.deleteTweet(id);
      return await tweetService.getTweets();
    });
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final tweetService = ref.read(tweetServiceProvider);
      return await tweetService.getTweets();
    });
  }
}
