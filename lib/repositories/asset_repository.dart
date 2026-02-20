import '../models/asset.dart';
import '../services/database_helper.dart';
import 'base_repository.dart';

class AssetRepository extends BaseRepository<Asset> {
  AssetRepository({DatabaseHelper? dbHelper})
      : super('assets', dbHelper: dbHelper);

  @override
  Asset fromJson(Map<String, dynamic> json) => Asset.fromJson(json);

  @override
  Map<String, dynamic> toJson(Asset entity) => entity.toJson();

  @override
  String getId(Asset entity) => entity.id;

  Future<List<Asset>> getAllAssets() => getAll(orderBy: 'createdAt DESC');

  Future<Asset?> getAssetById(String id) => getById(id);

  Future<void> createAsset(Asset asset) => create(asset);

  Future<void> updateAsset(Asset asset) => update(asset);

  Future<void> deleteAsset(String id) => delete(id);

  Future<List<Asset>> searchAssets(String query) async {
    final db = await dbHelper.database;
    final result = await db.query(
      tableName,
      where: 'name LIKE ? OR serialNumber LIKE ? OR location LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      orderBy: 'createdAt DESC',
    );
    return result.map((json) => Asset.fromJson(json)).toList();
  }

  Future<List<Asset>> filterAssets({
    String? status,
    String? type,
    String? department,
  }) {
    return filter({
      'status': status,
      'type': type,
      'department': department,
    }, orderBy: 'createdAt DESC');
  }
}
