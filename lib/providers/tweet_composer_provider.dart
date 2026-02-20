import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/tweet_composer_state.dart';
import '../models/draft_model.dart';
import '../models/queued_tweet_model.dart';
import 'tweet_provider.dart';
import 'hive_draft_provider.dart';
import 'hive_queue_provider.dart';
import 'settings_provider.dart';
import 'connectivity_provider.dart';
import 'notification_provider.dart';

part 'tweet_composer_provider.g.dart';

@riverpod
class TweetComposer extends _$TweetComposer {
  @override
  TweetComposerState build() {
    return const TweetComposerState();
  }

  void updateContent(String content) {
    state = state.copyWith(
      content: content,
      characterCount: content.length,
    );
    
    _autoSaveDraft();
  }

  void addImage(String imagePath) {
    state = state.copyWith(
      imagePaths: [...state.imagePaths, imagePath],
    );
  }

  void removeImage(int index) {
    final newImages = [...state.imagePaths];
    newImages.removeAt(index);
    state = state.copyWith(imagePaths: newImages);
  }

  void setScheduledTime(DateTime? time) {
    state = state.copyWith(
      scheduledTime: time,
      isScheduled: time != null,
    );
  }

  void clearSchedule() {
    state = state.copyWith(
      scheduledTime: null,
      isScheduled: false,
    );
  }

  bool get isValid {
    return state.content.isNotEmpty && state.characterCount <= 280;
  }

  Future<void> postTweet(int accountId) async {
    if (!isValid) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final isOnline = await ref.read(connectivityStatusProvider.future);
      
      if (!isOnline) {
        await ref.read(tweetQueueProvider.notifier).queueTweet(
          QueuedTweetModel(
            content: state.content,
            scheduledTime: state.scheduledTime,
            imagePaths: state.imagePaths,
            accountId: accountId,
            queuedAt: DateTime.now(),
          ),
        );
        state = state.copyWith(isLoading: false);
        reset();
        return;
      }
      
      await ref.read(tweetsProvider(accountId: accountId).notifier).createTweet(
        accountId: accountId,
        content: state.content,
        scheduledTime: state.scheduledTime,
      );
      
      if (state.scheduledTime != null) {
        final settings = await ref.read(settingsProvider.future);
        if (settings.beforePostNotification) {
          final notificationTime = state.scheduledTime!.subtract(const Duration(minutes: 5));
          await ref.read(notificationServiceProvider.notifier).scheduleNotification(
            id: DateTime.now().millisecondsSinceEpoch,
            title: 'Tweet scheduled',
            body: 'Your tweet will be posted in 5 minutes',
            scheduledTime: notificationTime,
          );
        }
      }
      
      reset();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> _autoSaveDraft() async {
    final settings = await ref.read(settingsProvider.future);
    if (!settings.autoSaveDrafts || state.content.isEmpty) return;
    
    await ref.read(hiveDraftsProvider.notifier).saveDraft(
      DraftModel(
        content: state.content,
        scheduledTime: state.scheduledTime,
        imagePaths: state.imagePaths,
        createdAt: DateTime.now(),
      ),
    );
  }

  void reset() {
    state = const TweetComposerState();
  }
}
