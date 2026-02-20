// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'repair_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RepairEntry _$RepairEntryFromJson(Map<String, dynamic> json) {
  return _RepairEntry.fromJson(json);
}

/// @nodoc
mixin _$RepairEntry {
  String get id => throw _privateConstructorUsedError;
  String get assetId => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get technicianId => throw _privateConstructorUsedError;
  double? get cost => throw _privateConstructorUsedError;
  double? get laborHours => throw _privateConstructorUsedError;
  List<String>? get partsUsed => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this RepairEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RepairEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RepairEntryCopyWith<RepairEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RepairEntryCopyWith<$Res> {
  factory $RepairEntryCopyWith(
    RepairEntry value,
    $Res Function(RepairEntry) then,
  ) = _$RepairEntryCopyWithImpl<$Res, RepairEntry>;
  @useResult
  $Res call({
    String id,
    String assetId,
    DateTime date,
    String description,
    String? technicianId,
    double? cost,
    double? laborHours,
    List<String>? partsUsed,
    String? status,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$RepairEntryCopyWithImpl<$Res, $Val extends RepairEntry>
    implements $RepairEntryCopyWith<$Res> {
  _$RepairEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RepairEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? date = null,
    Object? description = null,
    Object? technicianId = freezed,
    Object? cost = freezed,
    Object? laborHours = freezed,
    Object? partsUsed = freezed,
    Object? status = freezed,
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
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            technicianId: freezed == technicianId
                ? _value.technicianId
                : technicianId // ignore: cast_nullable_to_non_nullable
                      as String?,
            cost: freezed == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as double?,
            laborHours: freezed == laborHours
                ? _value.laborHours
                : laborHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            partsUsed: freezed == partsUsed
                ? _value.partsUsed
                : partsUsed // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$RepairEntryImplCopyWith<$Res>
    implements $RepairEntryCopyWith<$Res> {
  factory _$$RepairEntryImplCopyWith(
    _$RepairEntryImpl value,
    $Res Function(_$RepairEntryImpl) then,
  ) = __$$RepairEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String assetId,
    DateTime date,
    String description,
    String? technicianId,
    double? cost,
    double? laborHours,
    List<String>? partsUsed,
    String? status,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$RepairEntryImplCopyWithImpl<$Res>
    extends _$RepairEntryCopyWithImpl<$Res, _$RepairEntryImpl>
    implements _$$RepairEntryImplCopyWith<$Res> {
  __$$RepairEntryImplCopyWithImpl(
    _$RepairEntryImpl _value,
    $Res Function(_$RepairEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RepairEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? date = null,
    Object? description = null,
    Object? technicianId = freezed,
    Object? cost = freezed,
    Object? laborHours = freezed,
    Object? partsUsed = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$RepairEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        assetId: null == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        technicianId: freezed == technicianId
            ? _value.technicianId
            : technicianId // ignore: cast_nullable_to_non_nullable
                  as String?,
        cost: freezed == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as double?,
        laborHours: freezed == laborHours
            ? _value.laborHours
            : laborHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        partsUsed: freezed == partsUsed
            ? _value._partsUsed
            : partsUsed // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$RepairEntryImpl implements _RepairEntry {
  const _$RepairEntryImpl({
    required this.id,
    required this.assetId,
    required this.date,
    required this.description,
    this.technicianId,
    this.cost,
    this.laborHours,
    final List<String>? partsUsed,
    this.status,
    this.createdAt,
  }) : _partsUsed = partsUsed;

  factory _$RepairEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$RepairEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String assetId;
  @override
  final DateTime date;
  @override
  final String description;
  @override
  final String? technicianId;
  @override
  final double? cost;
  @override
  final double? laborHours;
  final List<String>? _partsUsed;
  @override
  List<String>? get partsUsed {
    final value = _partsUsed;
    if (value == null) return null;
    if (_partsUsed is EqualUnmodifiableListView) return _partsUsed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? status;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'RepairEntry(id: $id, assetId: $assetId, date: $date, description: $description, technicianId: $technicianId, cost: $cost, laborHours: $laborHours, partsUsed: $partsUsed, status: $status, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RepairEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.technicianId, technicianId) ||
                other.technicianId == technicianId) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.laborHours, laborHours) ||
                other.laborHours == laborHours) &&
            const DeepCollectionEquality().equals(
              other._partsUsed,
              _partsUsed,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    assetId,
    date,
    description,
    technicianId,
    cost,
    laborHours,
    const DeepCollectionEquality().hash(_partsUsed),
    status,
    createdAt,
  );

  /// Create a copy of RepairEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RepairEntryImplCopyWith<_$RepairEntryImpl> get copyWith =>
      __$$RepairEntryImplCopyWithImpl<_$RepairEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RepairEntryImplToJson(this);
  }
}

abstract class _RepairEntry implements RepairEntry {
  const factory _RepairEntry({
    required final String id,
    required final String assetId,
    required final DateTime date,
    required final String description,
    final String? technicianId,
    final double? cost,
    final double? laborHours,
    final List<String>? partsUsed,
    final String? status,
    final DateTime? createdAt,
  }) = _$RepairEntryImpl;

  factory _RepairEntry.fromJson(Map<String, dynamic> json) =
      _$RepairEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get assetId;
  @override
  DateTime get date;
  @override
  String get description;
  @override
  String? get technicianId;
  @override
  double? get cost;
  @override
  double? get laborHours;
  @override
  List<String>? get partsUsed;
  @override
  String? get status;
  @override
  DateTime? get createdAt;

  /// Create a copy of RepairEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RepairEntryImplCopyWith<_$RepairEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
