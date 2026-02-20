// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repair_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RepairEntryImpl _$$RepairEntryImplFromJson(Map<String, dynamic> json) =>
    _$RepairEntryImpl(
      id: json['id'] as String,
      assetId: json['assetId'] as String,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      technicianId: json['technicianId'] as String?,
      cost: (json['cost'] as num?)?.toDouble(),
      laborHours: (json['laborHours'] as num?)?.toDouble(),
      partsUsed: (json['partsUsed'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      status: json['status'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$RepairEntryImplToJson(_$RepairEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'assetId': instance.assetId,
      'date': instance.date.toIso8601String(),
      'description': instance.description,
      'technicianId': instance.technicianId,
      'cost': instance.cost,
      'laborHours': instance.laborHours,
      'partsUsed': instance.partsUsed,
      'status': instance.status,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
