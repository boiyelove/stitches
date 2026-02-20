import 'package:freezed_annotation/freezed_annotation.dart';

part 'tweet.freezed.dart';
part 'tweet.g.dart';

@freezed
class Tweet with _$Tweet {
  const factory Tweet({
    required int id,
    required int accountId,
    required String content,
    required String status,
    DateTime? scheduledTime,
    DateTime? postedAt,
    String? tweetId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Tweet;

  factory Tweet.fromJson(Map<String, dynamic> json) => _$TweetFromJson(json);
}
