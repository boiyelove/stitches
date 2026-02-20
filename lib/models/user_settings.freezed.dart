// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) {
  return _UserSettings.fromJson(json);
}

/// @nodoc
mixin _$UserSettings {
  bool get notificationsEnabled => throw _privateConstructorUsedError;
  bool get beforePostNotification => throw _privateConstructorUsedError;
  bool get postSuccessNotification => throw _privateConstructorUsedError;
  bool get postFailureNotification => throw _privateConstructorUsedError;
  String get defaultPostingTime => throw _privateConstructorUsedError;
  bool get autoSaveDrafts => throw _privateConstructorUsedError;
  String get theme => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSettingsCopyWith<UserSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSettingsCopyWith<$Res> {
  factory $UserSettingsCopyWith(
          UserSettings value, $Res Function(UserSettings) then) =
      _$UserSettingsCopyWithImpl<$Res, UserSettings>;
  @useResult
  $Res call(
      {bool notificationsEnabled,
      bool beforePostNotification,
      bool postSuccessNotification,
      bool postFailureNotification,
      String defaultPostingTime,
      bool autoSaveDrafts,
      String theme});
}

/// @nodoc
class _$UserSettingsCopyWithImpl<$Res, $Val extends UserSettings>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notificationsEnabled = null,
    Object? beforePostNotification = null,
    Object? postSuccessNotification = null,
    Object? postFailureNotification = null,
    Object? defaultPostingTime = null,
    Object? autoSaveDrafts = null,
    Object? theme = null,
  }) {
    return _then(_value.copyWith(
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      beforePostNotification: null == beforePostNotification
          ? _value.beforePostNotification
          : beforePostNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      postSuccessNotification: null == postSuccessNotification
          ? _value.postSuccessNotification
          : postSuccessNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      postFailureNotification: null == postFailureNotification
          ? _value.postFailureNotification
          : postFailureNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      defaultPostingTime: null == defaultPostingTime
          ? _value.defaultPostingTime
          : defaultPostingTime // ignore: cast_nullable_to_non_nullable
              as String,
      autoSaveDrafts: null == autoSaveDrafts
          ? _value.autoSaveDrafts
          : autoSaveDrafts // ignore: cast_nullable_to_non_nullable
              as bool,
      theme: null == theme
          ? _value.theme
          : theme // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSettingsImplCopyWith<$Res>
    implements $UserSettingsCopyWith<$Res> {
  factory _$$UserSettingsImplCopyWith(
          _$UserSettingsImpl value, $Res Function(_$UserSettingsImpl) then) =
      __$$UserSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool notificationsEnabled,
      bool beforePostNotification,
      bool postSuccessNotification,
      bool postFailureNotification,
      String defaultPostingTime,
      bool autoSaveDrafts,
      String theme});
}

/// @nodoc
class __$$UserSettingsImplCopyWithImpl<$Res>
    extends _$UserSettingsCopyWithImpl<$Res, _$UserSettingsImpl>
    implements _$$UserSettingsImplCopyWith<$Res> {
  __$$UserSettingsImplCopyWithImpl(
      _$UserSettingsImpl _value, $Res Function(_$UserSettingsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notificationsEnabled = null,
    Object? beforePostNotification = null,
    Object? postSuccessNotification = null,
    Object? postFailureNotification = null,
    Object? defaultPostingTime = null,
    Object? autoSaveDrafts = null,
    Object? theme = null,
  }) {
    return _then(_$UserSettingsImpl(
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      beforePostNotification: null == beforePostNotification
          ? _value.beforePostNotification
          : beforePostNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      postSuccessNotification: null == postSuccessNotification
          ? _value.postSuccessNotification
          : postSuccessNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      postFailureNotification: null == postFailureNotification
          ? _value.postFailureNotification
          : postFailureNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      defaultPostingTime: null == defaultPostingTime
          ? _value.defaultPostingTime
          : defaultPostingTime // ignore: cast_nullable_to_non_nullable
              as String,
      autoSaveDrafts: null == autoSaveDrafts
          ? _value.autoSaveDrafts
          : autoSaveDrafts // ignore: cast_nullable_to_non_nullable
              as bool,
      theme: null == theme
          ? _value.theme
          : theme // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSettingsImpl implements _UserSettings {
  const _$UserSettingsImpl(
      {this.notificationsEnabled = true,
      this.beforePostNotification = true,
      this.postSuccessNotification = true,
      this.postFailureNotification = false,
      this.defaultPostingTime = '09:00',
      this.autoSaveDrafts = true,
      this.theme = 'light'});

  factory _$UserSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSettingsImplFromJson(json);

  @override
  @JsonKey()
  final bool notificationsEnabled;
  @override
  @JsonKey()
  final bool beforePostNotification;
  @override
  @JsonKey()
  final bool postSuccessNotification;
  @override
  @JsonKey()
  final bool postFailureNotification;
  @override
  @JsonKey()
  final String defaultPostingTime;
  @override
  @JsonKey()
  final bool autoSaveDrafts;
  @override
  @JsonKey()
  final String theme;

  @override
  String toString() {
    return 'UserSettings(notificationsEnabled: $notificationsEnabled, beforePostNotification: $beforePostNotification, postSuccessNotification: $postSuccessNotification, postFailureNotification: $postFailureNotification, defaultPostingTime: $defaultPostingTime, autoSaveDrafts: $autoSaveDrafts, theme: $theme)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSettingsImpl &&
            (identical(other.notificationsEnabled, notificationsEnabled) ||
                other.notificationsEnabled == notificationsEnabled) &&
            (identical(other.beforePostNotification, beforePostNotification) ||
                other.beforePostNotification == beforePostNotification) &&
            (identical(
                    other.postSuccessNotification, postSuccessNotification) ||
                other.postSuccessNotification == postSuccessNotification) &&
            (identical(
                    other.postFailureNotification, postFailureNotification) ||
                other.postFailureNotification == postFailureNotification) &&
            (identical(other.defaultPostingTime, defaultPostingTime) ||
                other.defaultPostingTime == defaultPostingTime) &&
            (identical(other.autoSaveDrafts, autoSaveDrafts) ||
                other.autoSaveDrafts == autoSaveDrafts) &&
            (identical(other.theme, theme) || other.theme == theme));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      notificationsEnabled,
      beforePostNotification,
      postSuccessNotification,
      postFailureNotification,
      defaultPostingTime,
      autoSaveDrafts,
      theme);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      __$$UserSettingsImplCopyWithImpl<_$UserSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSettingsImplToJson(
      this,
    );
  }
}

abstract class _UserSettings implements UserSettings {
  const factory _UserSettings(
      {final bool notificationsEnabled,
      final bool beforePostNotification,
      final bool postSuccessNotification,
      final bool postFailureNotification,
      final String defaultPostingTime,
      final bool autoSaveDrafts,
      final String theme}) = _$UserSettingsImpl;

  factory _UserSettings.fromJson(Map<String, dynamic> json) =
      _$UserSettingsImpl.fromJson;

  @override
  bool get notificationsEnabled;
  @override
  bool get beforePostNotification;
  @override
  bool get postSuccessNotification;
  @override
  bool get postFailureNotification;
  @override
  String get defaultPostingTime;
  @override
  bool get autoSaveDrafts;
  @override
  String get theme;
  @override
  @JsonKey(ignore: true)
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
