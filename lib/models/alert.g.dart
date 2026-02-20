// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AlertImpl _$$AlertImplFromJson(Map<String, dynamic> json) => _$AlertImpl(
  id: json['id'] as String,
  type: json['type'] as String,
  priority: json['priority'] as String,
  message: json['message'] as String,
  assetId: json['assetId'] as String?,
  isRead: json['isRead'] as bool?,
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$$AlertImplToJson(_$AlertImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'priority': instance.priority,
      'message': instance.message,
      'assetId': instance.assetId,
      'isRead': instance.isRead,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
