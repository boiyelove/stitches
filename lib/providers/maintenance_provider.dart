import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/maintenance_task.dart';
import '../models/repair_entry.dart';
import '../repositories/maintenance_task_repository.dart';
import '../repositories/repair_entry_repository.dart';

final maintenanceTaskRepositoryProvider =
    Provider<MaintenanceTaskRepository>((ref) {
  return MaintenanceTaskRepository();
});

final repairEntryRepositoryProvider = Provider<RepairEntryRepository>((ref) {
  return RepairEntryRepository();
});

final maintenanceTasksProvider = FutureProvider<List<MaintenanceTask>>((ref) async {
  final taskRepo = ref.read(maintenanceTaskRepositoryProvider);
  return await taskRepo.getAllTasks();
});

final taskDetailProvider =
    FutureProvider.family<MaintenanceTask?, String>((ref, taskId) async {
  final taskRepo = ref.read(maintenanceTaskRepositoryProvider);
  return await taskRepo.getTaskById(taskId);
});

final overdueTasksProvider = FutureProvider<List<MaintenanceTask>>((ref) async {
  final taskRepo = ref.read(maintenanceTaskRepositoryProvider);
  return await taskRepo.getOverdueTasks();
});

final repairEntriesProvider = FutureProvider<List<RepairEntry>>((ref) async {
  final repairRepo = ref.read(repairEntryRepositoryProvider);
  return await repairRepo.getAllRepairs();
});

final repairDetailProvider =
    FutureProvider.family<RepairEntry?, String>((ref, repairId) async {
  final repairRepo = ref.read(repairEntryRepositoryProvider);
  return await repairRepo.getRepairById(repairId);
});

final assetRepairsProvider =
    FutureProvider.family<List<RepairEntry>, String>((ref, assetId) async {
  final repairRepo = ref.read(repairEntryRepositoryProvider);
  return await repairRepo.getRepairsByAsset(assetId);
});
