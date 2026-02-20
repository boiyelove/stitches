import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user_settings.dart';
import 'hive_settings_provider.dart';

part 'settings_provider.g.dart';

@riverpod
class Settings extends _$Settings {
  @override
  Future<UserSettings> build() async {
    final persisted = await ref.watch(hiveSettingsProvider.future);
    return persisted;
  }

  Future<void> updateNotifications(bool enabled) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(notificationsEnabled: enabled);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> updateBeforePostNotification(bool enabled) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(beforePostNotification: enabled);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> updatePostSuccessNotification(bool enabled) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(postSuccessNotification: enabled);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> updatePostFailureNotification(bool enabled) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(postFailureNotification: enabled);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> updateDefaultPostingTime(String time) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(defaultPostingTime: time);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> updateAutoSaveDrafts(bool enabled) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(autoSaveDrafts: enabled);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> updateTheme(String theme) async {
    final current = state.value ?? const UserSettings();
    final updated = current.copyWith(theme: theme);
    state = AsyncValue.data(updated);
    await ref.read(hiveSettingsProvider.notifier).save(updated);
  }

  Future<void> reset() async {
    state = const AsyncValue.data(UserSettings());
    await ref.read(hiveSettingsProvider.notifier).clear();
  }
}
