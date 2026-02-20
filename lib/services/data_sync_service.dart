import '../api/asset_api.dart';
import '../api/maintenance_api.dart';
import '../repositories/asset_repository.dart';
import '../repositories/repair_entry_repository.dart';
import '../services/connectivity_service.dart';
import '../services/sync_queue_service.dart';

class DataSyncService {
  DataSyncService({
    required this.assetApi,
    required this.maintenanceApi,
    required this.assetRepository,
    required this.repairRepository,
    required this.connectivityService,
    required this.syncQueueService,
  });

  final AssetApi assetApi;
  final MaintenanceApi maintenanceApi;
  final AssetRepository assetRepository;
  final RepairEntryRepository repairRepository;
  final ConnectivityService connectivityService;
  final SyncQueueService syncQueueService;

  Future<void> syncAssets() async {
    final isOnline = await connectivityService.checkConnectivity();
    if (!isOnline) return;

    try {
      final remoteAssets = await assetApi.getAssets();
      for (final asset in remoteAssets) {
        await assetRepository.createAsset(asset);
      }
    } catch (e) {
      // Sync failed, will retry later
    }
  }

  Future<void> syncRepairs() async {
    final isOnline = await connectivityService.checkConnectivity();
    if (!isOnline) return;

    try {
      final remoteRepairs = await maintenanceApi.getRepairs();
      for (final repair in remoteRepairs) {
        await repairRepository.createRepair(repair);
      }
    } catch (e) {
      // Sync failed, will retry later
    }
  }

  Future<void> syncQueuedOperations() async {
    final isOnline = await connectivityService.checkConnectivity();
    if (!isOnline) return;

    final queue = await syncQueueService.getQueue();
    final successfulIndices = <int>[];

    for (var i = 0; i < queue.length; i++) {
      try {
        await _processOperation(queue[i]);
        successfulIndices.add(i);
      } catch (e) {
        // Operation failed, keep in queue
      }
    }

    if (successfulIndices.isNotEmpty) {
      await syncQueueService.removeMultiple(successfulIndices);
    }
  }

  Future<void> _processOperation(Map<String, dynamic> operation) async {
    final type = operation['type'] as String;
    final entity = operation['entity'] as String;

    if (entity == 'asset') {
      if (type == 'create') {
        // Process create operation
      } else if (type == 'update') {
        // Process update operation
      } else if (type == 'delete') {
        // Process delete operation
      }
    }
  }

  Future<void> syncAll() async {
    await syncAssets();
    await syncRepairs();
    await syncQueuedOperations();
  }
}
