// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_preset.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SchedulePreset _$SchedulePresetFromJson(Map<String, dynamic> json) {
  return _SchedulePreset.fromJson(json);
}

/// @nodoc
mixin _$SchedulePreset {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get relativeTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SchedulePresetCopyWith<SchedulePreset> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchedulePresetCopyWith<$Res> {
  factory $SchedulePresetCopyWith(
          SchedulePreset value, $Res Function(SchedulePreset) then) =
      _$SchedulePresetCopyWithImpl<$Res, SchedulePreset>;
  @useResult
  $Res call({int id, String name, String relativeTime});
}

/// @nodoc
class _$SchedulePresetCopyWithImpl<$Res, $Val extends SchedulePreset>
    implements $SchedulePresetCopyWith<$Res> {
  _$SchedulePresetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? relativeTime = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      relativeTime: null == relativeTime
          ? _value.relativeTime
          : relativeTime // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SchedulePresetImplCopyWith<$Res>
    implements $SchedulePresetCopyWith<$Res> {
  factory _$$SchedulePresetImplCopyWith(_$SchedulePresetImpl value,
          $Res Function(_$SchedulePresetImpl) then) =
      __$$SchedulePresetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String relativeTime});
}

/// @nodoc
class __$$SchedulePresetImplCopyWithImpl<$Res>
    extends _$SchedulePresetCopyWithImpl<$Res, _$SchedulePresetImpl>
    implements _$$SchedulePresetImplCopyWith<$Res> {
  __$$SchedulePresetImplCopyWithImpl(
      _$SchedulePresetImpl _value, $Res Function(_$SchedulePresetImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? relativeTime = null,
  }) {
    return _then(_$SchedulePresetImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      relativeTime: null == relativeTime
          ? _value.relativeTime
          : relativeTime // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SchedulePresetImpl implements _SchedulePreset {
  const _$SchedulePresetImpl(
      {required this.id, required this.name, required this.relativeTime});

  factory _$SchedulePresetImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchedulePresetImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String relativeTime;

  @override
  String toString() {
    return 'SchedulePreset(id: $id, name: $name, relativeTime: $relativeTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchedulePresetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.relativeTime, relativeTime) ||
                other.relativeTime == relativeTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, relativeTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SchedulePresetImplCopyWith<_$SchedulePresetImpl> get copyWith =>
      __$$SchedulePresetImplCopyWithImpl<_$SchedulePresetImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SchedulePresetImplToJson(
      this,
    );
  }
}

abstract class _SchedulePreset implements SchedulePreset {
  const factory _SchedulePreset(
      {required final int id,
      required final String name,
      required final String relativeTime}) = _$SchedulePresetImpl;

  factory _SchedulePreset.fromJson(Map<String, dynamic> json) =
      _$SchedulePresetImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get relativeTime;
  @override
  @JsonKey(ignore: true)
  _$$SchedulePresetImplCopyWith<_$SchedulePresetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
