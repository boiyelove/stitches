import 'package:hive/hive.dart';

part 'draft_model.g.dart';

@HiveType(typeId: 0)
class DraftModel {
  @HiveField(0)
  final String content;

  @HiveField(1)
  final DateTime? scheduledTime;

  @HiveField(2)
  final List<String> imagePaths;

  @HiveField(3)
  final DateTime createdAt;

  DraftModel({
    required this.content,
    this.scheduledTime,
    required this.imagePaths,
    required this.createdAt,
  });
}
