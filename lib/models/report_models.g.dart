// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportFilterImpl _$$ReportFilterImplFromJson(Map<String, dynamic> json) =>
    _$ReportFilterImpl(
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      status: json['status'] as String?,
      type: json['type'] as String?,
      category: json['category'] as String?,
    );

Map<String, dynamic> _$$ReportFilterImplToJson(_$ReportFilterImpl instance) =>
    <String, dynamic>{
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'status': instance.status,
      'type': instance.type,
      'category': instance.category,
    };

_$CustomReportImpl _$$CustomReportImplFromJson(Map<String, dynamic> json) =>
    _$CustomReportImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      type: $enumDecode(_$ReportTypeEnumMap, json['type']),
      filter: ReportFilter.fromJson(json['filter'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$CustomReportImplToJson(_$CustomReportImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': _$ReportTypeEnumMap[instance.type]!,
      'filter': instance.filter,
      'createdAt': instance.createdAt.toIso8601String(),
      'description': instance.description,
    };

const _$ReportTypeEnumMap = {
  ReportType.maintenance: 'maintenance',
  ReportType.inventory: 'inventory',
  ReportType.repairs: 'repairs',
  ReportType.assets: 'assets',
  ReportType.custom: 'custom',
};

_$ReportDataImpl _$$ReportDataImplFromJson(Map<String, dynamic> json) =>
    _$ReportDataImpl(
      title: json['title'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      summary: json['summary'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ReportDataImplToJson(_$ReportDataImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'data': instance.data,
      'generatedAt': instance.generatedAt.toIso8601String(),
      'summary': instance.summary,
    };
