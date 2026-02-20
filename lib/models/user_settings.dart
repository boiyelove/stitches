import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_settings.freezed.dart';
part 'user_settings.g.dart';

@freezed
class UserSettings with _$UserSettings {
  const factory UserSettings({
    @Default(true) bool notificationsEnabled,
    @Default(true) bool beforePostNotification,
    @Default(true) bool postSuccessNotification,
    @Default(false) bool postFailureNotification,
    @Default('09:00') String defaultPostingTime,
    @Default(true) bool autoSaveDrafts,
    @Default('light') String theme,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}
