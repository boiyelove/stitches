import '../services/database_helper.dart';

abstract class BaseRepository<T> {
  BaseRepository(this.tableName, {DatabaseHelper? dbHelper})
      : dbHelper = dbHelper ?? DatabaseHelper.instance;

  final DatabaseHelper dbHelper;
  final String tableName;

  T fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson(T entity);
  String getId(T entity);

  Future<List<T>> getAll({String? orderBy}) async {
    final db = await dbHelper.database;
    final result = await db.query(tableName, orderBy: orderBy);
    return result.map((json) => fromJson(json)).toList();
  }

  Future<T?> getById(String id) async {
    final db = await dbHelper.database;
    final result = await db.query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isEmpty) return null;
    return fromJson(result.first);
  }

  Future<void> create(T entity) async {
    final db = await dbHelper.database;
    await db.insert(tableName, toJson(entity));
  }

  Future<void> update(T entity) async {
    final db = await dbHelper.database;
    await db.update(
      tableName,
      toJson(entity),
      where: 'id = ?',
      whereArgs: [getId(entity)],
    );
  }

  Future<void> delete(String id) async {
    final db = await dbHelper.database;
    await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<T>> filter(Map<String, dynamic> filters, {String? orderBy}) async {
    final db = await dbHelper.database;
    final conditions = <String>[];
    final args = <dynamic>[];

    filters.forEach((key, value) {
      if (value != null) {
        conditions.add('$key = ?');
        args.add(value);
      }
    });

    final result = await db.query(
      tableName,
      where: conditions.isEmpty ? null : conditions.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
      orderBy: orderBy,
    );
    return result.map((json) => fromJson(json)).toList();
  }
}
