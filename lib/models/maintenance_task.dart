import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance_task.freezed.dart';
part 'maintenance_task.g.dart';

@freezed
class MaintenanceTask with _$MaintenanceTask {
  const factory MaintenanceTask({
    required String id,
    required String assetId,
    required String type,
    required String status,
    required DateTime scheduledDate,
    String? assignedTo,
    String? description,
    String? priority,
    DateTime? completedDate,
    DateTime? createdAt,
  }) = _MaintenanceTask;

  factory MaintenanceTask.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceTaskFromJson(json);
}
