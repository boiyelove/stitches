import '../models/repair_entry.dart';
import '../services/database_helper.dart';
import 'base_repository.dart';

class RepairEntryRepository extends BaseRepository<RepairEntry> {
  RepairEntryRepository({DatabaseHelper? dbHelper})
      : super('repair_entries', dbHelper: dbHelper);

  @override
  RepairEntry fromJson(Map<String, dynamic> json) => RepairEntry.fromJson(json);

  @override
  Map<String, dynamic> toJson(RepairEntry entity) => entity.toJson();

  @override
  String getId(RepairEntry entity) => entity.id;

  Future<List<RepairEntry>> getAllRepairs() => getAll(orderBy: 'date DESC');

  Future<RepairEntry?> getRepairById(String id) => getById(id);

  Future<void> createRepair(RepairEntry repair) => create(repair);

  Future<void> updateRepair(RepairEntry repair) => update(repair);

  Future<void> deleteRepair(String id) => delete(id);

  Future<List<RepairEntry>> getRecentRepairs({int limit = 10}) async {
    final db = await dbHelper.database;
    final result = await db.query(
      tableName,
      orderBy: 'date DESC',
      limit: limit,
    );
    return result.map((json) => RepairEntry.fromJson(json)).toList();
  }

  Future<List<RepairEntry>> getRepairsByAsset(String assetId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      tableName,
      where: 'assetId = ?',
      whereArgs: [assetId],
      orderBy: 'date DESC',
    );
    return result.map((json) => RepairEntry.fromJson(json)).toList();
  }
}
