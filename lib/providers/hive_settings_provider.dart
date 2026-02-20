import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:convert';
import '../models/user_settings.dart';

part 'hive_settings_provider.g.dart';

@riverpod
Future<Box<String>> settingsBox(SettingsBoxRef ref) async {
  return await Hive.openBox<String>('settings');
}

@riverpod
class HiveSettings extends _$HiveSettings {
  static const String _key = 'user_settings';

  @override
  Future<UserSettings> build() async {
    final box = await ref.watch(settingsBoxProvider.future);
    final json = box.get(_key);
    
    if (json != null) {
      try {
        return UserSettings.fromJson(Map<String, dynamic>.from(jsonDecode(json)));
      } catch (e) {
        return const UserSettings();
      }
    }
    
    return const UserSettings();
  }

  Future<void> save(UserSettings settings) async {
    final box = await ref.read(settingsBoxProvider.future);
    final json = jsonEncode(settings.toJson());
    await box.put(_key, json);
    state = AsyncValue.data(settings);
  }

  Future<void> clear() async {
    final box = await ref.read(settingsBoxProvider.future);
    await box.delete(_key);
    state = const AsyncValue.data(UserSettings());
  }
}
