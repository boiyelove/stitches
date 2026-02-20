import 'package:hive/hive.dart';

part 'queued_tweet_model.g.dart';

@HiveType(typeId: 1)
class QueuedTweetModel {
  @HiveField(0)
  final String content;

  @HiveField(1)
  final DateTime? scheduledTime;

  @HiveField(2)
  final List<String> imagePaths;

  @HiveField(3)
  final int accountId;

  @HiveField(4)
  final DateTime queuedAt;

  QueuedTweetModel({
    required this.content,
    this.scheduledTime,
    required this.imagePaths,
    required this.accountId,
    required this.queuedAt,
  });
}
