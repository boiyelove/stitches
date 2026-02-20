import '../services/database_helper.dart';

class ReportsRepository {
  ReportsRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  final DatabaseHelper _dbHelper;

  Future<Map<String, dynamic>> getMaintenanceStats({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await _dbHelper.database;
    
    final start = startDate?.toIso8601String() ?? DateTime(2020).toIso8601String();
    final end = endDate?.toIso8601String() ?? DateTime.now().toIso8601String();

    final totalRepairs = await db.rawQuery(
      'SELECT COUNT(*) as count FROM repair_entries WHERE date BETWEEN ? AND ?',
      [start, end],
    );

    final totalCost = await db.rawQuery(
      'SELECT SUM(cost) as total FROM repair_entries WHERE date BETWEEN ? AND ?',
      [start, end],
    );

    final totalHours = await db.rawQuery(
      'SELECT SUM(laborHours) as total FROM repair_entries WHERE date BETWEEN ? AND ?',
      [start, end],
    );

    final completedTasks = await db.rawQuery(
      'SELECT COUNT(*) as count FROM maintenance_tasks WHERE status = ? AND scheduledDate BETWEEN ? AND ?',
      ['Completed', start, end],
    );

    final overdueTasks = await db.rawQuery(
      'SELECT COUNT(*) as count FROM maintenance_tasks WHERE status != ? AND scheduledDate < ?',
      ['Completed', DateTime.now().toIso8601String()],
    );

    return {
      'totalRepairs': totalRepairs.first['count'] ?? 0,
      'totalCost': totalCost.first['total'] ?? 0.0,
      'totalLaborHours': totalHours.first['total'] ?? 0.0,
      'completedTasks': completedTasks.first['count'] ?? 0,
      'overdueTasks': overdueTasks.first['count'] ?? 0,
    };
  }

  Future<Map<String, dynamic>> getInventoryStats() async {
    final db = await _dbHelper.database;

    final totalParts = await db.rawQuery('SELECT COUNT(*) as count FROM parts');
    
    final totalValue = await db.rawQuery(
      'SELECT SUM(quantity * unitCost) as total FROM parts WHERE unitCost IS NOT NULL',
    );

    final lowStockCount = await db.rawQuery(
      'SELECT COUNT(*) as count FROM parts WHERE quantity <= reorderLevel',
    );

    final outOfStock = await db.rawQuery(
      'SELECT COUNT(*) as count FROM parts WHERE quantity = 0',
    );

    return {
      'totalParts': totalParts.first['count'] ?? 0,
      'totalValue': totalValue.first['total'] ?? 0.0,
      'lowStockCount': lowStockCount.first['count'] ?? 0,
      'outOfStockCount': outOfStock.first['count'] ?? 0,
    };
  }

  Future<List<Map<String, dynamic>>> getTopCostlyRepairs({int limit = 5}) async {
    final db = await _dbHelper.database;
    
    final result = await db.rawQuery('''
      SELECT r.description, r.cost, r.date, a.name as assetName
      FROM repair_entries r
      LEFT JOIN assets a ON r.assetId = a.id
      WHERE r.cost IS NOT NULL
      ORDER BY r.cost DESC
      LIMIT ?
    ''', [limit]);

    return result;
  }

  Future<List<Map<String, dynamic>>> getMostUsedParts({int limit = 5}) async {
    final db = await _dbHelper.database;
    
    final result = await db.rawQuery('''
      SELECT name, quantity, reorderLevel, unitCost
      FROM parts
      ORDER BY (reorderLevel - quantity) DESC
      LIMIT ?
    ''', [limit]);

    return result;
  }
}
