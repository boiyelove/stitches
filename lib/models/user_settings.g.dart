// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSettingsImpl _$$UserSettingsImplFromJson(Map<String, dynamic> json) =>
    _$UserSettingsImpl(
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      beforePostNotification: json['beforePostNotification'] as bool? ?? true,
      postSuccessNotification: json['postSuccessNotification'] as bool? ?? true,
      postFailureNotification:
          json['postFailureNotification'] as bool? ?? false,
      defaultPostingTime: json['defaultPostingTime'] as String? ?? '09:00',
      autoSaveDrafts: json['autoSaveDrafts'] as bool? ?? true,
      theme: json['theme'] as String? ?? 'light',
    );

Map<String, dynamic> _$$UserSettingsImplToJson(_$UserSettingsImpl instance) =>
    <String, dynamic>{
      'notificationsEnabled': instance.notificationsEnabled,
      'beforePostNotification': instance.beforePostNotification,
      'postSuccessNotification': instance.postSuccessNotification,
      'postFailureNotification': instance.postFailureNotification,
      'defaultPostingTime': instance.defaultPostingTime,
      'autoSaveDrafts': instance.autoSaveDrafts,
      'theme': instance.theme,
    };
