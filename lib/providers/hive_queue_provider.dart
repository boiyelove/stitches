import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/queued_tweet_model.dart';
import 'connectivity_provider.dart';
import 'service_providers.dart';

part 'hive_queue_provider.g.dart';

@riverpod
Future<Box<QueuedTweetModel>> queueBox(QueueBoxRef ref) async {
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(QueuedTweetModelAdapter());
  }
  return await Hive.openBox<QueuedTweetModel>('tweet_queue');
}

@riverpod
class TweetQueue extends _$TweetQueue {
  @override
  Future<List<QueuedTweetModel>> build() async {
    final box = await ref.watch(queueBoxProvider.future);
    
    ref.listen(connectivityProvider, (previous, next) {
      next.whenData((isOnline) {
        if (isOnline) {
          syncQueue();
        }
      });
    });
    
    return box.values.toList();
  }

  Future<void> queueTweet(QueuedTweetModel tweet) async {
    final box = await ref.read(queueBoxProvider.future);
    await box.add(tweet);
    ref.invalidateSelf();
  }

  Future<void> syncQueue() async {
    final box = await ref.read(queueBoxProvider.future);
    final tweets = box.values.toList();
    
    if (tweets.isEmpty) return;
    
    final tweetService = ref.read(tweetServiceProvider);
    
    for (var i = 0; i < tweets.length; i++) {
      final tweet = tweets[i];
      try {
        await tweetService.createTweet(
          accountId: tweet.accountId,
          content: tweet.content,
          scheduledTime: tweet.scheduledTime,
        );
        await box.deleteAt(i);
      } catch (e) {
        // Keep in queue if failed
      }
    }
    
    ref.invalidateSelf();
  }

  Future<void> clearQueue() async {
    final box = await ref.read(queueBoxProvider.future);
    await box.clear();
    ref.invalidateSelf();
  }
}
