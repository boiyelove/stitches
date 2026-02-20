import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_models.freezed.dart';
part 'report_models.g.dart';

enum ReportType { maintenance, inventory, repairs, assets, custom }

enum ExportFormat { csv, json }

@freezed
class ReportFilter with _$ReportFilter {
  const factory ReportFilter({
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    String? type,
    String? category,
  }) = _ReportFilter;

  factory ReportFilter.fromJson(Map<String, dynamic> json) =>
      _$ReportFilterFromJson(json);
}

@freezed
class CustomReport with _$CustomReport {
  const factory CustomReport({
    required String id,
    required String title,
    required ReportType type,
    required ReportFilter filter,
    required DateTime createdAt,
    String? description,
  }) = _CustomReport;

  factory CustomReport.fromJson(Map<String, dynamic> json) =>
      _$CustomReportFromJson(json);
}

@freezed
class ReportData with _$ReportData {
  const factory ReportData({
    required String title,
    required List<Map<String, dynamic>> data,
    required DateTime generatedAt,
    Map<String, dynamic>? summary,
  }) = _ReportData;

  factory ReportData.fromJson(Map<String, dynamic> json) =>
      _$ReportDataFromJson(json);
}
