import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository.instance;
});

final notificationsEnabledProvider = StateNotifierProvider<NotificationsNotifier, bool>((ref) {
  return NotificationsNotifier(ref.read(settingsRepositoryProvider));
});

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, String>((ref) {
  return ThemeModeNotifier(ref.read(settingsRepositoryProvider));
});

class NotificationsNotifier extends StateNotifier<bool> {
  NotificationsNotifier(this._repository) : super(true) {
    _loadSetting();
  }

  final SettingsRepository _repository;

  Future<void> _loadSetting() async {
    state = await _repository.getNotificationsEnabled();
  }

  Future<void> toggle(bool newValue) async {
    await _repository.setNotificationsEnabled(newValue);
    state = newValue;
  }
}

class ThemeModeNotifier extends StateNotifier<String> {
  ThemeModeNotifier(this._repository) : super('dark') {
    _loadSetting();
  }

  final SettingsRepository _repository;

  Future<void> _loadSetting() async {
    state = await _repository.getThemeMode();
  }

  Future<void> setTheme(String mode) async {
    await _repository.setThemeMode(mode);
    state = mode;
  }
}
