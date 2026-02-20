import 'dart:convert';
import 'dart:io';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/asset.dart';
import '../models/maintenance_task.dart';
import '../models/part.dart';
import '../models/repair_entry.dart';
import '../repositories/asset_repository.dart';
import '../repositories/maintenance_task_repository.dart';
import '../repositories/part_repository.dart';
import '../repositories/repair_entry_repository.dart';

enum ExportEntity { assets, parts, tasks, repairs, all }

class ExportImportService {
  ExportImportService({
    AssetRepository? assetRepo,
    PartRepository? partRepo,
    MaintenanceTaskRepository? taskRepo,
    RepairEntryRepository? repairRepo,
  })  : _assetRepo = assetRepo ?? AssetRepository(),
        _partRepo = partRepo ?? PartRepository(),
        _taskRepo = taskRepo ?? MaintenanceTaskRepository(),
        _repairRepo = repairRepo ?? RepairEntryRepository();

  final AssetRepository _assetRepo;
  final PartRepository _partRepo;
  final MaintenanceTaskRepository _taskRepo;
  final RepairEntryRepository _repairRepo;

  Future<String> exportToJson(ExportEntity entity) async {
    final data = await _getEntityData(entity);
    final json = jsonEncode(data);
    
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/export_${entity.name}_${DateTime.now().millisecondsSinceEpoch}.json');
    await file.writeAsString(json);
    
    return file.path;
  }

  Future<String> exportToCsv(ExportEntity entity) async {
    if (entity == ExportEntity.all) {
      throw ArgumentError('CSV export not supported for all entities');
    }

    final data = await _getEntityData(entity);
    if (data.isEmpty) return '';

    final rows = <List<dynamic>>[];
    rows.add((data.first as Map<String, dynamic>).keys.toList());
    
    for (final item in data) {
      rows.add((item as Map<String, dynamic>).values.toList());
    }

    final csv = const ListToCsvConverter().convert(rows);
    
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/export_${entity.name}_${DateTime.now().millisecondsSinceEpoch}.csv');
    await file.writeAsString(csv);
    
    return file.path;
  }

  Future<void> importFromJson(String filePath, ExportEntity entity) async {
    final file = File(filePath);
    final content = await file.readAsString();
    final data = jsonDecode(content) as List;

    for (final item in data) {
      await _importEntity(entity, item as Map<String, dynamic>);
    }
  }

  Future<void> importFromCsv(String filePath, ExportEntity entity) async {
    final file = File(filePath);
    final content = await file.readAsString();
    final rows = const CsvToListConverter().convert(content);

    if (rows.isEmpty) return;

    final headers = rows.first.map((e) => e.toString()).toList();
    
    for (var i = 1; i < rows.length; i++) {
      final map = <String, dynamic>{};
      for (var j = 0; j < headers.length; j++) {
        map[headers[j]] = rows[i][j];
      }
      await _importEntity(entity, map);
    }
  }

  Future<String?> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json', 'csv'],
    );
    return result?.files.single.path;
  }

  Future<List<dynamic>> _getEntityData(ExportEntity entity) async {
    switch (entity) {
      case ExportEntity.assets:
        final items = await _assetRepo.getAll();
        return items.map((e) => e.toJson()).toList();
      case ExportEntity.parts:
        final items = await _partRepo.getAll();
        return items.map((e) => e.toJson()).toList();
      case ExportEntity.tasks:
        final items = await _taskRepo.getAll();
        return items.map((e) => e.toJson()).toList();
      case ExportEntity.repairs:
        final items = await _repairRepo.getAll();
        return items.map((e) => e.toJson()).toList();
      case ExportEntity.all:
        return [
          {'assets': await _assetRepo.getAll().then((l) => l.map((e) => e.toJson()).toList())},
          {'parts': await _partRepo.getAll().then((l) => l.map((e) => e.toJson()).toList())},
          {'tasks': await _taskRepo.getAll().then((l) => l.map((e) => e.toJson()).toList())},
          {'repairs': await _repairRepo.getAll().then((l) => l.map((e) => e.toJson()).toList())},
        ];
    }
  }

  Future<void> _importEntity(ExportEntity entity, Map<String, dynamic> data) async {
    switch (entity) {
      case ExportEntity.assets:
        await _assetRepo.create(Asset.fromJson(data));
        break;
      case ExportEntity.parts:
        await _partRepo.create(Part.fromJson(data));
        break;
      case ExportEntity.tasks:
        await _taskRepo.create(MaintenanceTask.fromJson(data));
        break;
      case ExportEntity.repairs:
        await _repairRepo.create(RepairEntry.fromJson(data));
        break;
      case ExportEntity.all:
        break;
    }
  }
}
