import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:repairs/models/asset.dart';
import 'package:repairs/repositories/asset_repository.dart';
import 'package:repairs/services/database_helper.dart';
import 'package:sqflite/sqflite.dart';

import 'asset_repository_test.mocks.dart';

@GenerateMocks([DatabaseHelper, Database])
void main() {
  late AssetRepository repository;
  late MockDatabaseHelper mockDbHelper;
  late MockDatabase mockDb;

  setUp(() {
    mockDbHelper = MockDatabaseHelper();
    mockDb = MockDatabase();
    repository = AssetRepository(dbHelper: mockDbHelper);
  });

  group('AssetRepository', () {
    test('getAllAssets returns list of assets', () async {
      when(mockDbHelper.database).thenAnswer((_) async => mockDb);
      when(mockDb.query('assets', orderBy: 'createdAt DESC')).thenAnswer(
        (_) async => [
          {
            'id': '1',
            'name': 'Test Asset',
            'type': 'Equipment',
            'status': 'Active',
            'location': 'Building A',
            'createdAt': DateTime.now().toIso8601String(),
          }
        ],
      );

      final assets = await repository.getAllAssets();

      expect(assets, isA<List<Asset>>());
      expect(assets.length, 1);
      expect(assets.first.name, 'Test Asset');
    });

    test('createAsset inserts asset into database', () async {
      final asset = Asset(
        id: '1',
        name: 'New Asset',
        type: 'Equipment',
        status: 'Active',
        location: 'Building A',
        createdAt: DateTime.now(),
      );

      when(mockDbHelper.database).thenAnswer((_) async => mockDb);
      when(mockDb.insert('assets', any)).thenAnswer((_) async => 1);

      await repository.createAsset(asset);

      verify(mockDb.insert('assets', any)).called(1);
    });

    test('deleteAsset removes asset from database', () async {
      when(mockDbHelper.database).thenAnswer((_) async => mockDb);
      when(mockDb.delete('assets', where: 'id = ?', whereArgs: ['1']))
          .thenAnswer((_) async => 1);

      await repository.deleteAsset('1');

      verify(mockDb.delete('assets', where: 'id = ?', whereArgs: ['1']))
          .called(1);
    });
  });
}
