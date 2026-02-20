import '../services/database_helper.dart';

class ReportRepository {
  ReportRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  final DatabaseHelper _dbHelper;

  Future<Map<String, dynamic>> getMaintenanceSummary({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await _dbHelper.database;
    
    final whereClause = _buildDateFilter('scheduledDate', startDate, endDate);
    
    final total = await db.query('maintenance_tasks', 
      where: whereClause['where'] as String?, 
      whereArgs: whereClause['args'] as List<Object?>?);
    final completed = await db.query('maintenance_tasks', 
      where: "${whereClause['where']} AND status = 'completed'", 
      whereArgs: whereClause['args'] as List<Object?>?);
    final overdue = await db.query('maintenance_tasks',
      where: "${whereClause['where']} AND status = 'overdue'",
      whereArgs: whereClause['args'] as List<Object?>?);

    return {
      'total': total.length,
      'completed': completed.length,
      'overdue': overdue.length,
      'pending': total.length - completed.length - overdue.length,
    };
  }

  Future<Map<String, dynamic>> getInventorySummary() async {
    final db = await _dbHelper.database;
    
    final total = await db.query('parts');
    final lowStock = await db.rawQuery(
      'SELECT * FROM parts WHERE quantity <= reorderLevel'
    );
    final totalValue = await db.rawQuery(
      'SELECT SUM(quantity * unitCost) as total FROM parts'
    );

    return {
      'totalParts': total.length,
      'lowStock': lowStock.length,
      'totalValue': totalValue.first['total'] ?? 0,
    };
  }

  Future<Map<String, dynamic>> getRepairsSummary({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await _dbHelper.database;
    
    final whereClause = _buildDateFilter('date', startDate, endDate);
    
    final total = await db.query('repair_entries', 
      where: whereClause['where'] as String?, 
      whereArgs: whereClause['args'] as List<Object?>?);
    final completed = await db.query('repair_entries',
      where: "${whereClause['where']} AND status = 'completed'",
      whereArgs: whereClause['args'] as List<Object?>?);
    final totalCost = await db.rawQuery(
      'SELECT SUM(cost) as total FROM repair_entries WHERE ${whereClause['where']}',
      whereClause['args'] as List<Object?>?
    );

    return {
      'total': total.length,
      'completed': completed.length,
      'inProgress': total.length - completed.length,
      'totalCost': totalCost.first['total'] ?? 0,
    };
  }

  Future<Map<String, dynamic>> getAssetsSummary() async {
    final db = await _dbHelper.database;
    
    final total = await db.query('assets');
    final active = await db.query('assets', where: "status = 'active'");
    final maintenance = await db.query('assets', where: "status = 'maintenance'");
    final retired = await db.query('assets', where: "status = 'retired'");

    return {
      'total': total.length,
      'active': active.length,
      'maintenance': maintenance.length,
      'retired': retired.length,
    };
  }

  Future<List<Map<String, dynamic>>> getMaintenanceTrends({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final db = await _dbHelper.database;
    
    final result = await db.rawQuery('''
      SELECT 
        DATE(scheduledDate) as date,
        COUNT(*) as count,
        SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) as completed
      FROM maintenance_tasks
      WHERE scheduledDate BETWEEN ? AND ?
      GROUP BY DATE(scheduledDate)
      ORDER BY date
    ''', [startDate.toIso8601String(), endDate.toIso8601String()]);

    return result;
  }

  Future<List<Map<String, dynamic>>> getTopAssetsByRepairs({int limit = 10}) async {
    final db = await _dbHelper.database;
    
    final result = await db.rawQuery('''
      SELECT 
        a.id,
        a.name,
        COUNT(r.id) as repairCount,
        SUM(r.cost) as totalCost
      FROM assets a
      LEFT JOIN repair_entries r ON a.id = r.assetId
      GROUP BY a.id
      ORDER BY repairCount DESC
      LIMIT ?
    ''', [limit]);

    return result;
  }

  Map<String, dynamic> _buildDateFilter(String column, DateTime? startDate, DateTime? endDate) {
    if (startDate != null && endDate != null) {
      return {
        'where': '$column BETWEEN ? AND ?',
        'args': <Object?>[startDate.toIso8601String(), endDate.toIso8601String()],
      };
    } else if (startDate != null) {
      return {
        'where': '$column >= ?',
        'args': <Object?>[startDate.toIso8601String()],
      };
    } else if (endDate != null) {
      return {
        'where': '$column <= ?',
        'args': <Object?>[endDate.toIso8601String()],
      };
    }
    return {'where': '1=1', 'args': <Object?>[]};
  }
}
