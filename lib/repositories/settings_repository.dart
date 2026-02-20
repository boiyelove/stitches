import 'package:hive_flutter/hive_flutter.dart';

class SettingsRepository {
  SettingsRepository._();

  static final SettingsRepository instance = SettingsRepository._();
  static const String _boxName = 'settings';
  static const String _notificationsKey = 'notifications_enabled';
  static const String _themeKey = 'theme_mode';
  static const String _languageKey = 'language';

  Box<dynamic>? _box;

  Future<Box<dynamic>> get box async {
    _box ??= await Hive.openBox(_boxName);
    return _box!;
  }

  Future<bool> getNotificationsEnabled() async {
    final b = await box;
    return b.get(_notificationsKey, defaultValue: true) as bool;
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    final b = await box;
    await b.put(_notificationsKey, enabled);
  }

  Future<String> getThemeMode() async {
    final b = await box;
    return b.get(_themeKey, defaultValue: 'dark') as String;
  }

  Future<void> setThemeMode(String mode) async {
    final b = await box;
    await b.put(_themeKey, mode);
  }

  Future<String> getLanguage() async {
    final b = await box;
    return b.get(_languageKey, defaultValue: 'en') as String;
  }

  Future<void> setLanguage(String language) async {
    final b = await box;
    await b.put(_languageKey, language);
  }

  Future<void> clearAllSettings() async {
    final b = await box;
    await b.clear();
  }
}
