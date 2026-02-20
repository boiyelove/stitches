import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/preset_hive_adapter.dart';
import '../models/schedule_preset.dart';

part 'hive_preset_provider.g.dart';

@riverpod
class HivePresetProvider extends _$HivePresetProvider {
  static const String _boxName = 'presets';
  Box<PresetHiveModel>? _box;

  @override
  Future<void> build() async {
    await _initBox();
  }

  Future<void> _initBox() async {
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(PresetHiveModelAdapter());
    }
    _box = await Hive.openBox<PresetHiveModel>(_boxName);
  }

  Future<List<SchedulePreset>> getPresets() async {
    if (_box == null) await _initBox();
    return _box!.values.map((e) => e.toPreset()).toList();
  }

  Future<void> savePresets(List<SchedulePreset> presets) async {
    if (_box == null) await _initBox();
    await _box!.clear();
    for (var preset in presets) {
      await _box!.add(PresetHiveModel.fromPreset(preset));
    }
  }

  Future<void> addPreset(SchedulePreset preset) async {
    if (_box == null) await _initBox();
    await _box!.add(PresetHiveModel.fromPreset(preset));
  }

  Future<void> removePreset(int id) async {
    if (_box == null) await _initBox();
    final key = _box!.values.toList().indexWhere((e) => e.id == id);
    if (key != -1) {
      await _box!.deleteAt(key);
    }
  }
}
