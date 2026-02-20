import '../models/maintenance_task.dart';
import '../models/repair_entry.dart';
import 'base_api.dart';

class MaintenanceApi extends BaseApi {
  MaintenanceApi(super.apiService);

  Future<List<MaintenanceTask>> getTasks() => getList('/maintenance/tasks', 'tasks', MaintenanceTask.fromJson);

  Future<MaintenanceTask?> createTask(MaintenanceTask task) => post('/maintenance/tasks', task.toJson(), MaintenanceTask.fromJson);

  Future<List<RepairEntry>> getRepairs() => getList('/maintenance/repairs', 'repairs', RepairEntry.fromJson);

  Future<RepairEntry?> createRepair(RepairEntry repair) => post('/maintenance/repairs', repair.toJson(), RepairEntry.fromJson);

  Future<bool> deleteRepair(String id) => deleteResource('/maintenance/repairs/$id');
}
