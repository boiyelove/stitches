import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user.dart';
import '../services/database_helper.dart';

class AuthRepository {
  AuthRepository({
    DatabaseHelper? dbHelper,
    FlutterSecureStorage? secureStorage,
  })  : _dbHelper = dbHelper ?? DatabaseHelper.instance,
        _secureStorage = secureStorage ?? const FlutterSecureStorage();

  final DatabaseHelper _dbHelper;
  final FlutterSecureStorage _secureStorage;

  Future<User?> login(String email, String password) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isEmpty) return null;

    final user = User.fromJson(result.first);
    await _secureStorage.write(key: 'userId', value: user.id);
    await _secureStorage.write(key: 'userEmail', value: user.email);
    return user;
  }

  Future<User> register({
    required String id,
    required String name,
    required String email,
    required String password,
    required String role,
    String? phone,
    String? department,
  }) async {
    final db = await _dbHelper.database;
    final user = User(
      id: id,
      name: name,
      email: email,
      role: role,
      phone: phone,
      department: department,
      createdAt: DateTime.now(),
    );

    await db.insert(
      'users',
      {
        ...user.toJson(),
        'password': password,
      },
      conflictAlgorithm: ConflictAlgorithm.fail,
    );

    await _secureStorage.write(key: 'userId', value: user.id);
    await _secureStorage.write(key: 'userEmail', value: user.email);
    return user;
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: 'userId');
    await _secureStorage.delete(key: 'userEmail');
  }

  Future<User?> getCurrentUser() async {
    final userId = await _secureStorage.read(key: 'userId');
    if (userId == null) return null;

    final db = await _dbHelper.database;
    final result = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );

    if (result.isEmpty) return null;
    return User.fromJson(result.first);
  }

  Future<bool> isLoggedIn() async {
    final userId = await _secureStorage.read(key: 'userId');
    return userId != null;
  }
}
