// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MaintenanceTask _$MaintenanceTaskFromJson(Map<String, dynamic> json) {
  return _MaintenanceTask.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceTask {
  String get id => throw _privateConstructorUsedError;
  String get assetId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get scheduledDate => throw _privateConstructorUsedError;
  String? get assignedTo => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get priority => throw _privateConstructorUsedError;
  DateTime? get completedDate => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceTask to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceTaskCopyWith<MaintenanceTask> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceTaskCopyWith<$Res> {
  factory $MaintenanceTaskCopyWith(
    MaintenanceTask value,
    $Res Function(MaintenanceTask) then,
  ) = _$MaintenanceTaskCopyWithImpl<$Res, MaintenanceTask>;
  @useResult
  $Res call({
    String id,
    String assetId,
    String type,
    String status,
    DateTime scheduledDate,
    String? assignedTo,
    String? description,
    String? priority,
    DateTime? completedDate,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$MaintenanceTaskCopyWithImpl<$Res, $Val extends MaintenanceTask>
    implements $MaintenanceTaskCopyWith<$Res> {
  _$MaintenanceTaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? type = null,
    Object? status = null,
    Object? scheduledDate = null,
    Object? assignedTo = freezed,
    Object? description = freezed,
    Object? priority = freezed,
    Object? completedDate = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            assetId: null == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledDate: null == scheduledDate
                ? _value.scheduledDate
                : scheduledDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            assignedTo: freezed == assignedTo
                ? _value.assignedTo
                : assignedTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            priority: freezed == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String?,
            completedDate: freezed == completedDate
                ? _value.completedDate
                : completedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceTaskImplCopyWith<$Res>
    implements $MaintenanceTaskCopyWith<$Res> {
  factory _$$MaintenanceTaskImplCopyWith(
    _$MaintenanceTaskImpl value,
    $Res Function(_$MaintenanceTaskImpl) then,
  ) = __$$MaintenanceTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String assetId,
    String type,
    String status,
    DateTime scheduledDate,
    String? assignedTo,
    String? description,
    String? priority,
    DateTime? completedDate,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$MaintenanceTaskImplCopyWithImpl<$Res>
    extends _$MaintenanceTaskCopyWithImpl<$Res, _$MaintenanceTaskImpl>
    implements _$$MaintenanceTaskImplCopyWith<$Res> {
  __$$MaintenanceTaskImplCopyWithImpl(
    _$MaintenanceTaskImpl _value,
    $Res Function(_$MaintenanceTaskImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? type = null,
    Object? status = null,
    Object? scheduledDate = null,
    Object? assignedTo = freezed,
    Object? description = freezed,
    Object? priority = freezed,
    Object? completedDate = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$MaintenanceTaskImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        assetId: null == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledDate: null == scheduledDate
            ? _value.scheduledDate
            : scheduledDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        assignedTo: freezed == assignedTo
            ? _value.assignedTo
            : assignedTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        priority: freezed == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String?,
        completedDate: freezed == completedDate
            ? _value.completedDate
            : completedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceTaskImpl implements _MaintenanceTask {
  const _$MaintenanceTaskImpl({
    required this.id,
    required this.assetId,
    required this.type,
    required this.status,
    required this.scheduledDate,
    this.assignedTo,
    this.description,
    this.priority,
    this.completedDate,
    this.createdAt,
  });

  factory _$MaintenanceTaskImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceTaskImplFromJson(json);

  @override
  final String id;
  @override
  final String assetId;
  @override
  final String type;
  @override
  final String status;
  @override
  final DateTime scheduledDate;
  @override
  final String? assignedTo;
  @override
  final String? description;
  @override
  final String? priority;
  @override
  final DateTime? completedDate;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'MaintenanceTask(id: $id, assetId: $assetId, type: $type, status: $status, scheduledDate: $scheduledDate, assignedTo: $assignedTo, description: $description, priority: $priority, completedDate: $completedDate, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceTaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.assignedTo, assignedTo) ||
                other.assignedTo == assignedTo) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.completedDate, completedDate) ||
                other.completedDate == completedDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    assetId,
    type,
    status,
    scheduledDate,
    assignedTo,
    description,
    priority,
    completedDate,
    createdAt,
  );

  /// Create a copy of MaintenanceTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceTaskImplCopyWith<_$MaintenanceTaskImpl> get copyWith =>
      __$$MaintenanceTaskImplCopyWithImpl<_$MaintenanceTaskImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceTaskImplToJson(this);
  }
}

abstract class _MaintenanceTask implements MaintenanceTask {
  const factory _MaintenanceTask({
    required final String id,
    required final String assetId,
    required final String type,
    required final String status,
    required final DateTime scheduledDate,
    final String? assignedTo,
    final String? description,
    final String? priority,
    final DateTime? completedDate,
    final DateTime? createdAt,
  }) = _$MaintenanceTaskImpl;

  factory _MaintenanceTask.fromJson(Map<String, dynamic> json) =
      _$MaintenanceTaskImpl.fromJson;

  @override
  String get id;
  @override
  String get assetId;
  @override
  String get type;
  @override
  String get status;
  @override
  DateTime get scheduledDate;
  @override
  String? get assignedTo;
  @override
  String? get description;
  @override
  String? get priority;
  @override
  DateTime? get completedDate;
  @override
  DateTime? get createdAt;

  /// Create a copy of MaintenanceTask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceTaskImplCopyWith<_$MaintenanceTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
