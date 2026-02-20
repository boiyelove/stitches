import 'package:hive/hive.dart';
import '../models/schedule_preset.dart';

part 'preset_hive_adapter.g.dart';

@HiveType(typeId: 4)
class PresetHiveModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String relativeTime;

  PresetHiveModel({
    required this.id,
    required this.name,
    required this.relativeTime,
  });

  factory PresetHiveModel.fromPreset(SchedulePreset preset) {
    return PresetHiveModel(
      id: preset.id,
      name: preset.name,
      relativeTime: preset.relativeTime,
    );
  }

  SchedulePreset toPreset() {
    return SchedulePreset(
      id: id,
      name: name,
      relativeTime: relativeTime,
    );
  }
}
