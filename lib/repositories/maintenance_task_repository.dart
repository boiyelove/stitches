import '../models/maintenance_task.dart';
import '../services/database_helper.dart';
import 'base_repository.dart';

class MaintenanceTaskRepository extends BaseRepository<MaintenanceTask> {
  MaintenanceTaskRepository({DatabaseHelper? dbHelper})
      : super('maintenance_tasks', dbHelper: dbHelper);

  @override
  MaintenanceTask fromJson(Map<String, dynamic> json) => MaintenanceTask.fromJson(json);

  @override
  Map<String, dynamic> toJson(MaintenanceTask entity) => entity.toJson();

  @override
  String getId(MaintenanceTask entity) => entity.id;

  Future<List<MaintenanceTask>> getAllTasks() => getAll(orderBy: 'scheduledDate DESC');

  Future<MaintenanceTask?> getTaskById(String id) => getById(id);

  Future<void> createTask(MaintenanceTask task) => create(task);

  Future<void> updateTask(MaintenanceTask task) => update(task);

  Future<void> deleteTask(String id) => delete(id);

  Future<List<MaintenanceTask>> getOverdueTasks() async {
    final db = await dbHelper.database;
    final now = DateTime.now().toIso8601String();
    final result = await db.query(
      tableName,
      where: 'scheduledDate < ? AND status != ?',
      whereArgs: [now, 'Completed'],
      orderBy: 'scheduledDate ASC',
    );
    return result.map((json) => MaintenanceTask.fromJson(json)).toList();
  }
}
