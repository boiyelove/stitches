// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MaintenanceTaskImpl _$$MaintenanceTaskImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenanceTaskImpl(
  id: json['id'] as String,
  assetId: json['assetId'] as String,
  type: json['type'] as String,
  status: json['status'] as String,
  scheduledDate: DateTime.parse(json['scheduledDate'] as String),
  assignedTo: json['assignedTo'] as String?,
  description: json['description'] as String?,
  priority: json['priority'] as String?,
  completedDate: json['completedDate'] == null
      ? null
      : DateTime.parse(json['completedDate'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$MaintenanceTaskImplToJson(
  _$MaintenanceTaskImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'assetId': instance.assetId,
  'type': instance.type,
  'status': instance.status,
  'scheduledDate': instance.scheduledDate.toIso8601String(),
  'assignedTo': instance.assignedTo,
  'description': instance.description,
  'priority': instance.priority,
  'completedDate': instance.completedDate?.toIso8601String(),
  'createdAt': instance.createdAt?.toIso8601String(),
};
