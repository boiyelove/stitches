import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/schedule_preset.dart';
import '../services/preset_service.dart';

part 'preset_provider.g.dart';

@riverpod
PresetService presetService(PresetServiceRef ref) {
  return PresetService();
}

@riverpod
class PresetList extends _$PresetList {
  @override
  Future<List<SchedulePreset>> build() async {
    return await ref.read(presetServiceProvider).getPresets();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => 
      ref.read(presetServiceProvider).getPresets()
    );
  }

  Future<void> addPreset(String name, String relativeTime) async {
    await ref.read(presetServiceProvider).createPreset(name, relativeTime);
    await refresh();
  }

  Future<void> removePreset(int id) async {
    await ref.read(presetServiceProvider).deletePreset(id);
    await refresh();
  }
}
