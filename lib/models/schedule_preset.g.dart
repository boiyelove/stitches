// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_preset.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SchedulePresetImpl _$$SchedulePresetImplFromJson(Map<String, dynamic> json) =>
    _$SchedulePresetImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      relativeTime: json['relativeTime'] as String,
    );

Map<String, dynamic> _$$SchedulePresetImplToJson(
        _$SchedulePresetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'relativeTime': instance.relativeTime,
    };
