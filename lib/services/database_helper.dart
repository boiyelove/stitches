import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._init();

  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('repairs.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/$filePath';

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
      onOpen: (db) async {
        await _createIndices(db);
        await _seedDefaultUser(db);
        await _seedSampleData(db);
      },
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL,
        phone TEXT,
        department TEXT,
        createdAt TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE assets (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        status TEXT NOT NULL,
        serialNumber TEXT,
        manufacturer TEXT,
        model TEXT,
        location TEXT,
        department TEXT,
        purchaseDate TEXT,
        warrantyExpiration TEXT,
        createdAt TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE maintenance_tasks (
        id TEXT PRIMARY KEY,
        assetId TEXT NOT NULL,
        type TEXT NOT NULL,
        status TEXT NOT NULL,
        scheduledDate TEXT NOT NULL,
        assignedTo TEXT,
        description TEXT,
        priority TEXT,
        completedDate TEXT,
        createdAt TEXT,
        FOREIGN KEY (assetId) REFERENCES assets (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE repair_entries (
        id TEXT PRIMARY KEY,
        assetId TEXT NOT NULL,
        date TEXT NOT NULL,
        description TEXT NOT NULL,
        technicianId TEXT,
        cost REAL,
        laborHours REAL,
        partsUsed TEXT,
        status TEXT,
        createdAt TEXT,
        FOREIGN KEY (assetId) REFERENCES assets (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE parts (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        reorderLevel INTEGER NOT NULL,
        sku TEXT,
        category TEXT,
        supplierId TEXT,
        unitCost REAL,
        location TEXT,
        createdAt TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE suppliers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        contactPerson TEXT,
        email TEXT,
        phone TEXT,
        address TEXT,
        createdAt TEXT
      )
    ''');

    await _seedDefaultUser(db);
  }

  Future<void> _seedDefaultUser(Database db) async {
    final existing = await db.query('users', where: 'email = ?', whereArgs: ['admin@repairs.com']);
    if (existing.isEmpty) {
      await db.insert('users', {
        'id': 'admin-001',
        'name': 'Admin User',
        'email': 'admin@repairs.com',
        'password': 'admin123',
        'role': 'admin',
        'createdAt': DateTime.now().toIso8601String(),
      });
    }
  }

  Future<void> _seedSampleData(Database db) async {
    final assetCount = await db.query('assets');
    if (assetCount.isNotEmpty) return;

    final now = DateTime.now();

    try {
      await db.insert('users', {
        'id': 'tech-001',
        'name': 'John Smith',
        'email': 'john@repairs.com',
        'password': 'tech123',
        'role': 'technician',
        'phone': '+1234567890',
        'department': 'Maintenance',
        'createdAt': now.toIso8601String(),
      });
    } catch (e) {
      // User already exists, skip
    }

    try {
      await db.insert('users', {
        'id': 'tech-002',
        'name': 'Sarah Johnson',
        'email': 'sarah@repairs.com',
        'password': 'tech123',
        'role': 'technician',
        'phone': '+1234567891',
        'department': 'Maintenance',
        'createdAt': now.toIso8601String(),
      });
    } catch (e) {
      // User already exists, skip
    }

    await db.insert('suppliers', {
      'id': 'sup-001',
      'name': 'Industrial Parts Co',
      'contactPerson': 'Mike Wilson',
      'email': 'mike@industrialparts.com',
      'phone': '+1234567892',
      'address': '123 Industrial Ave',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('suppliers', {
      'id': 'sup-002',
      'name': 'Equipment Supply Inc',
      'contactPerson': 'Lisa Brown',
      'email': 'lisa@equipmentsupply.com',
      'phone': '+1234567893',
      'address': '456 Supply Street',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('assets', {
      'id': 'asset-001',
      'name': 'CNC Machine #1',
      'type': 'Machine',
      'status': 'active',
      'location': 'Factory Floor A',
      'purchaseDate': now.subtract(const Duration(days: 730)).toIso8601String(),
      'warrantyExpiration': now.add(const Duration(days: 365)).toIso8601String(),
      'createdAt': now.toIso8601String(),
    });

    await db.insert('assets', {
      'id': 'asset-002',
      'name': 'Hydraulic Press #2',
      'type': 'Machine',
      'status': 'active',
      'location': 'Factory Floor B',
      'purchaseDate': now.subtract(const Duration(days: 365)).toIso8601String(),
      'warrantyExpiration': now.add(const Duration(days: 730)).toIso8601String(),
      'createdAt': now.toIso8601String(),
    });

    await db.insert('assets', {
      'id': 'asset-003',
      'name': 'Conveyor Belt System',
      'type': 'Equipment',
      'status': 'maintenance',
      'location': 'Warehouse',
      'purchaseDate': now.subtract(const Duration(days: 1095)).toIso8601String(),
      'createdAt': now.toIso8601String(),
    });

    await db.insert('parts', {
      'id': 'part-001',
      'name': 'Hydraulic Oil Filter',
      'quantity': 15,
      'reorderLevel': 5,
      'sku': 'HOF-2024',
      'category': 'Filters',
      'supplierId': 'sup-001',
      'unitCost': 25.50,
      'location': 'Shelf A-12',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('parts', {
      'id': 'part-002',
      'name': 'Bearing Set 6205',
      'quantity': 8,
      'reorderLevel': 10,
      'sku': 'BRG-6205',
      'category': 'Bearings',
      'supplierId': 'sup-001',
      'unitCost': 45.00,
      'location': 'Shelf B-05',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('parts', {
      'id': 'part-003',
      'name': 'V-Belt A-Section',
      'quantity': 3,
      'reorderLevel': 8,
      'sku': 'VBT-A50',
      'category': 'Belts',
      'supplierId': 'sup-002',
      'unitCost': 18.75,
      'location': 'Shelf C-03',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('parts', {
      'id': 'part-004',
      'name': 'Motor Coupling',
      'quantity': 12,
      'reorderLevel': 6,
      'sku': 'MC-100',
      'category': 'Couplings',
      'supplierId': 'sup-002',
      'unitCost': 32.00,
      'location': 'Shelf A-08',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('maintenance_tasks', {
      'id': 'task-001',
      'assetId': 'asset-001',
      'type': 'Preventive',
      'status': 'completed',
      'scheduledDate': now.subtract(const Duration(days: 7)).toIso8601String(),
      'assignedTo': 'tech-001',
      'description': 'Monthly lubrication and inspection',
      'priority': 'medium',
      'completedDate': now.subtract(const Duration(days: 6)).toIso8601String(),
      'createdAt': now.subtract(const Duration(days: 14)).toIso8601String(),
    });

    await db.insert('maintenance_tasks', {
      'id': 'task-002',
      'assetId': 'asset-002',
      'type': 'Preventive',
      'status': 'pending',
      'scheduledDate': now.add(const Duration(days: 3)).toIso8601String(),
      'assignedTo': 'tech-002',
      'description': 'Quarterly hydraulic system check',
      'priority': 'high',
      'createdAt': now.toIso8601String(),
    });

    await db.insert('maintenance_tasks', {
      'id': 'task-003',
      'assetId': 'asset-003',
      'type': 'Corrective',
      'status': 'overdue',
      'scheduledDate': now.subtract(const Duration(days: 2)).toIso8601String(),
      'assignedTo': 'tech-001',
      'description': 'Replace worn conveyor belt',
      'priority': 'critical',
      'createdAt': now.subtract(const Duration(days: 5)).toIso8601String(),
    });

    await db.insert('repair_entries', {
      'id': 'repair-001',
      'assetId': 'asset-001',
      'date': now.subtract(const Duration(days: 30)).toIso8601String(),
      'description': 'Replaced faulty motor bearing',
      'technicianId': 'tech-001',
      'cost': 150.00,
      'laborHours': 2.5,
      'partsUsed': 'part-002',
      'status': 'completed',
      'createdAt': now.subtract(const Duration(days: 30)).toIso8601String(),
    });

    await db.insert('repair_entries', {
      'id': 'repair-002',
      'assetId': 'asset-003',
      'date': now.subtract(const Duration(days: 5)).toIso8601String(),
      'description': 'Belt tension adjustment and alignment',
      'technicianId': 'tech-002',
      'cost': 75.00,
      'laborHours': 1.5,
      'partsUsed': 'part-003',
      'status': 'completed',
      'createdAt': now.subtract(const Duration(days: 5)).toIso8601String(),
    });

    await db.insert('repair_entries', {
      'id': 'repair-003',
      'assetId': 'asset-002',
      'date': now.toIso8601String(),
      'description': 'Hydraulic oil leak repair',
      'technicianId': 'tech-001',
      'cost': 200.00,
      'laborHours': 3.0,
      'partsUsed': 'part-001',
      'status': 'in-progress',
      'createdAt': now.toIso8601String(),
    });
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }

  Future<void> _createIndices(Database db) async {
    await db.execute('CREATE INDEX IF NOT EXISTS idx_assets_status ON assets(status)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_assets_type ON assets(type)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_assets_created ON assets(createdAt)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_parts_quantity ON parts(quantity)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_parts_reorder ON parts(reorderLevel)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_repairs_date ON repair_entries(date)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_repairs_status ON repair_entries(status)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_tasks_scheduled ON maintenance_tasks(scheduledDate)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_tasks_status ON maintenance_tasks(status)');
  }
}
