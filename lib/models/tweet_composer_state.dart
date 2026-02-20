import 'package:freezed_annotation/freezed_annotation.dart';

part 'tweet_composer_state.freezed.dart';

@freezed
class TweetComposerState with _$TweetComposerState {
  const factory TweetComposerState({
    @Default('') String content,
    @Default(0) int characterCount,
    @Default([]) List<String> imagePaths,
    DateTime? scheduledTime,
    @Default(false) bool isScheduled,
    @Default(false) bool isLoading,
    String? error,
  }) = _TweetComposerState;
}
