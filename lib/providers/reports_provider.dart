import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/reports_repository.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  return ReportsRepository();
});

final maintenanceStatsProvider =
    FutureProvider<Map<String, dynamic>>((ref) async {
  final reportsRepo = ref.read(reportsRepositoryProvider);
  return await reportsRepo.getMaintenanceStats();
});

final inventoryStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final reportsRepo = ref.read(reportsRepositoryProvider);
  return await reportsRepo.getInventoryStats();
});

final topCostlyRepairsProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final reportsRepo = ref.read(reportsRepositoryProvider);
  return await reportsRepo.getTopCostlyRepairs();
});

final mostUsedPartsProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final reportsRepo = ref.read(reportsRepositoryProvider);
  return await reportsRepo.getMostUsedParts();
});
