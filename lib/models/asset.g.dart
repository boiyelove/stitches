// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssetImpl _$$AssetImplFromJson(Map<String, dynamic> json) => _$AssetImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  type: json['type'] as String,
  status: json['status'] as String,
  serialNumber: json['serialNumber'] as String?,
  manufacturer: json['manufacturer'] as String?,
  model: json['model'] as String?,
  location: json['location'] as String?,
  department: json['department'] as String?,
  purchaseDate: json['purchaseDate'] == null
      ? null
      : DateTime.parse(json['purchaseDate'] as String),
  warrantyExpiration: json['warrantyExpiration'] == null
      ? null
      : DateTime.parse(json['warrantyExpiration'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$AssetImplToJson(_$AssetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'status': instance.status,
      'serialNumber': instance.serialNumber,
      'manufacturer': instance.manufacturer,
      'model': instance.model,
      'location': instance.location,
      'department': instance.department,
      'purchaseDate': instance.purchaseDate?.toIso8601String(),
      'warrantyExpiration': instance.warrantyExpiration?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };
