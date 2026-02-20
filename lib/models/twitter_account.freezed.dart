// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'twitter_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TwitterAccount _$TwitterAccountFromJson(Map<String, dynamic> json) {
  return _TwitterAccount.fromJson(json);
}

/// @nodoc
mixin _$TwitterAccount {
  int get id => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  String get twitterUserId => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get accessToken => throw _privateConstructorUsedError;
  String get accessTokenSecret => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TwitterAccountCopyWith<TwitterAccount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TwitterAccountCopyWith<$Res> {
  factory $TwitterAccountCopyWith(
          TwitterAccount value, $Res Function(TwitterAccount) then) =
      _$TwitterAccountCopyWithImpl<$Res, TwitterAccount>;
  @useResult
  $Res call(
      {int id,
      int userId,
      String twitterUserId,
      String username,
      String accessToken,
      String accessTokenSecret,
      DateTime createdAt});
}

/// @nodoc
class _$TwitterAccountCopyWithImpl<$Res, $Val extends TwitterAccount>
    implements $TwitterAccountCopyWith<$Res> {
  _$TwitterAccountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? twitterUserId = null,
    Object? username = null,
    Object? accessToken = null,
    Object? accessTokenSecret = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      twitterUserId: null == twitterUserId
          ? _value.twitterUserId
          : twitterUserId // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      accessTokenSecret: null == accessTokenSecret
          ? _value.accessTokenSecret
          : accessTokenSecret // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TwitterAccountImplCopyWith<$Res>
    implements $TwitterAccountCopyWith<$Res> {
  factory _$$TwitterAccountImplCopyWith(_$TwitterAccountImpl value,
          $Res Function(_$TwitterAccountImpl) then) =
      __$$TwitterAccountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int userId,
      String twitterUserId,
      String username,
      String accessToken,
      String accessTokenSecret,
      DateTime createdAt});
}

/// @nodoc
class __$$TwitterAccountImplCopyWithImpl<$Res>
    extends _$TwitterAccountCopyWithImpl<$Res, _$TwitterAccountImpl>
    implements _$$TwitterAccountImplCopyWith<$Res> {
  __$$TwitterAccountImplCopyWithImpl(
      _$TwitterAccountImpl _value, $Res Function(_$TwitterAccountImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? twitterUserId = null,
    Object? username = null,
    Object? accessToken = null,
    Object? accessTokenSecret = null,
    Object? createdAt = null,
  }) {
    return _then(_$TwitterAccountImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      twitterUserId: null == twitterUserId
          ? _value.twitterUserId
          : twitterUserId // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      accessTokenSecret: null == accessTokenSecret
          ? _value.accessTokenSecret
          : accessTokenSecret // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TwitterAccountImpl implements _TwitterAccount {
  const _$TwitterAccountImpl(
      {required this.id,
      required this.userId,
      required this.twitterUserId,
      required this.username,
      required this.accessToken,
      required this.accessTokenSecret,
      required this.createdAt});

  factory _$TwitterAccountImpl.fromJson(Map<String, dynamic> json) =>
      _$$TwitterAccountImplFromJson(json);

  @override
  final int id;
  @override
  final int userId;
  @override
  final String twitterUserId;
  @override
  final String username;
  @override
  final String accessToken;
  @override
  final String accessTokenSecret;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'TwitterAccount(id: $id, userId: $userId, twitterUserId: $twitterUserId, username: $username, accessToken: $accessToken, accessTokenSecret: $accessTokenSecret, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TwitterAccountImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.twitterUserId, twitterUserId) ||
                other.twitterUserId == twitterUserId) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.accessTokenSecret, accessTokenSecret) ||
                other.accessTokenSecret == accessTokenSecret) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, twitterUserId,
      username, accessToken, accessTokenSecret, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TwitterAccountImplCopyWith<_$TwitterAccountImpl> get copyWith =>
      __$$TwitterAccountImplCopyWithImpl<_$TwitterAccountImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TwitterAccountImplToJson(
      this,
    );
  }
}

abstract class _TwitterAccount implements TwitterAccount {
  const factory _TwitterAccount(
      {required final int id,
      required final int userId,
      required final String twitterUserId,
      required final String username,
      required final String accessToken,
      required final String accessTokenSecret,
      required final DateTime createdAt}) = _$TwitterAccountImpl;

  factory _TwitterAccount.fromJson(Map<String, dynamic> json) =
      _$TwitterAccountImpl.fromJson;

  @override
  int get id;
  @override
  int get userId;
  @override
  String get twitterUserId;
  @override
  String get username;
  @override
  String get accessToken;
  @override
  String get accessTokenSecret;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$TwitterAccountImplCopyWith<_$TwitterAccountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
