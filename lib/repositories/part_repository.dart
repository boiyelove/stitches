import '../models/part.dart';
import '../services/database_helper.dart';
import 'base_repository.dart';

class PartRepository extends BaseRepository<Part> {
  PartRepository({DatabaseHelper? dbHelper})
      : super('parts', dbHelper: dbHelper);

  @override
  Part fromJson(Map<String, dynamic> json) => Part.fromJson(json);

  @override
  Map<String, dynamic> toJson(Part entity) => entity.toJson();

  @override
  String getId(Part entity) => entity.id;

  Future<List<Part>> getAllParts() => getAll(orderBy: 'name ASC');

  Future<Part?> getPartById(String id) => getById(id);

  Future<void> createPart(Part part) => create(part);

  Future<void> updatePart(Part part) => update(part);

  Future<void> deletePart(String id) => delete(id);

  Future<List<Part>> getLowStockParts() async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      'SELECT * FROM $tableName WHERE quantity <= reorderLevel ORDER BY quantity ASC',
    );
    return result.map((json) => Part.fromJson(json)).toList();
  }
}
