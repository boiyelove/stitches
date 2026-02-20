import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:repairs/models/user.dart';
import 'package:repairs/repositories/auth_repository.dart';
import 'package:repairs/services/database_helper.dart';
import 'package:sqflite/sqflite.dart';

import 'auth_repository_test.mocks.dart';

@GenerateMocks([DatabaseHelper, Database, FlutterSecureStorage])
void main() {
  late AuthRepository repository;
  late MockDatabaseHelper mockDbHelper;
  late MockDatabase mockDb;
  late MockFlutterSecureStorage mockStorage;

  setUp(() {
    mockDbHelper = MockDatabaseHelper();
    mockDb = MockDatabase();
    mockStorage = MockFlutterSecureStorage();
    repository = AuthRepository(
      dbHelper: mockDbHelper,
      secureStorage: mockStorage,
    );
  });

  group('AuthRepository', () {
    test('login returns user when credentials are valid', () async {
      when(mockDbHelper.database).thenAnswer((_) async => mockDb);
      when(mockDb.query(
        'users',
        where: 'email = ? AND password = ?',
        whereArgs: ['test@example.com', 'password123'],
      )).thenAnswer(
        (_) async => [
          {
            'id': '1',
            'name': 'Test User',
            'email': 'test@example.com',
            'password': 'password123',
            'role': 'admin',
            'createdAt': DateTime.now().toIso8601String(),
          }
        ],
      );

      when(mockStorage.write(key: 'user_id', value: '1'))
          .thenAnswer((_) async => {});

      final user = await repository.login('test@example.com', 'password123');

      expect(user, isA<User>());
      expect(user?.email, 'test@example.com');
      verify(mockStorage.write(key: 'user_id', value: '1')).called(1);
    });

    test('login returns null when credentials are invalid', () async {
      when(mockDbHelper.database).thenAnswer((_) async => mockDb);
      when(mockDb.query(
        'users',
        where: 'email = ? AND password = ?',
        whereArgs: ['test@example.com', 'wrong'],
      )).thenAnswer((_) async => []);

      final user = await repository.login('test@example.com', 'wrong');

      expect(user, isNull);
    });

    test('logout clears stored user id', () async {
      when(mockStorage.delete(key: 'user_id')).thenAnswer((_) async => {});

      await repository.logout();

      verify(mockStorage.delete(key: 'user_id')).called(1);
    });
  });
}
