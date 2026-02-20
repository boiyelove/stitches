// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'part.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartImpl _$$PartImplFromJson(Map<String, dynamic> json) => _$PartImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: (json['quantity'] as num).toInt(),
  reorderLevel: (json['reorderLevel'] as num).toInt(),
  sku: json['sku'] as String?,
  category: json['category'] as String?,
  supplierId: json['supplierId'] as String?,
  unitCost: (json['unitCost'] as num?)?.toDouble(),
  location: json['location'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$PartImplToJson(_$PartImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': instance.quantity,
      'reorderLevel': instance.reorderLevel,
      'sku': instance.sku,
      'category': instance.category,
      'supplierId': instance.supplierId,
      'unitCost': instance.unitCost,
      'location': instance.location,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
