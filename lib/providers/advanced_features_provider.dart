import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/report_models.dart';
import '../repositories/report_repository.dart';
import '../services/export_import_service.dart';
import '../services/search_service.dart';

final searchServiceProvider = Provider<SearchService>((ref) => SearchService());

final exportImportServiceProvider = Provider<ExportImportService>((ref) => ExportImportService());

final reportRepositoryProvider = Provider<ReportRepository>((ref) => ReportRepository());

final searchResultsProvider = FutureProvider.family<List<SearchResult>, String>((ref, query) async {
  final service = ref.read(searchServiceProvider);
  return service.search(query);
});

final maintenanceSummaryProvider = FutureProvider.family<Map<String, dynamic>, ReportFilter>((ref, filter) async {
  final repo = ref.read(reportRepositoryProvider);
  return repo.getMaintenanceSummary(
    startDate: filter.startDate,
    endDate: filter.endDate,
  );
});

final inventorySummaryProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final repo = ref.read(reportRepositoryProvider);
  return repo.getInventorySummary();
});

final repairsSummaryProvider = FutureProvider.family<Map<String, dynamic>, ReportFilter>((ref, filter) async {
  final repo = ref.read(reportRepositoryProvider);
  return repo.getRepairsSummary(
    startDate: filter.startDate,
    endDate: filter.endDate,
  );
});

final assetsSummaryProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final repo = ref.read(reportRepositoryProvider);
  return repo.getAssetsSummary();
});

final maintenanceTrendsProvider = FutureProvider.family<List<Map<String, dynamic>>, ReportFilter>((ref, filter) async {
  if (filter.startDate == null || filter.endDate == null) return [];
  final repo = ref.read(reportRepositoryProvider);
  return repo.getMaintenanceTrends(
    startDate: filter.startDate!,
    endDate: filter.endDate!,
  );
});

final topAssetsByRepairsProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final repo = ref.read(reportRepositoryProvider);
  return repo.getTopAssetsByRepairs();
});
