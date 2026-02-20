import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/asset_api.dart';
import '../api/maintenance_api.dart';
import '../providers/api_provider.dart';
import '../providers/connectivity_provider.dart';
import '../providers/sync_queue_provider.dart';
import '../repositories/asset_repository.dart';
import '../repositories/repair_entry_repository.dart';
import '../services/data_sync_service.dart';

final assetApiProvider = Provider<AssetApi>((ref) {
  return AssetApi(ref.read(apiServiceProvider));
});

final maintenanceApiProvider = Provider<MaintenanceApi>((ref) {
  return MaintenanceApi(ref.read(apiServiceProvider));
});

final dataSyncServiceProvider = Provider<DataSyncService>((ref) {
  return DataSyncService(
    assetApi: ref.read(assetApiProvider),
    maintenanceApi: ref.read(maintenanceApiProvider),
    assetRepository: AssetRepository(),
    repairRepository: RepairEntryRepository(),
    connectivityService: ref.read(connectivityServiceProvider),
    syncQueueService: ref.read(syncQueueServiceProvider),
  );
});
