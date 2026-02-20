// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tweet_analytics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TweetAnalytics _$TweetAnalyticsFromJson(Map<String, dynamic> json) {
  return _TweetAnalytics.fromJson(json);
}

/// @nodoc
mixin _$TweetAnalytics {
  int get id => throw _privateConstructorUsedError;
  int get tweetId => throw _privateConstructorUsedError;
  int get likes => throw _privateConstructorUsedError;
  int get retweets => throw _privateConstructorUsedError;
  int get replies => throw _privateConstructorUsedError;
  int get impressions => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TweetAnalyticsCopyWith<TweetAnalytics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TweetAnalyticsCopyWith<$Res> {
  factory $TweetAnalyticsCopyWith(
          TweetAnalytics value, $Res Function(TweetAnalytics) then) =
      _$TweetAnalyticsCopyWithImpl<$Res, TweetAnalytics>;
  @useResult
  $Res call(
      {int id,
      int tweetId,
      int likes,
      int retweets,
      int replies,
      int impressions,
      DateTime lastUpdated});
}

/// @nodoc
class _$TweetAnalyticsCopyWithImpl<$Res, $Val extends TweetAnalytics>
    implements $TweetAnalyticsCopyWith<$Res> {
  _$TweetAnalyticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tweetId = null,
    Object? likes = null,
    Object? retweets = null,
    Object? replies = null,
    Object? impressions = null,
    Object? lastUpdated = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      tweetId: null == tweetId
          ? _value.tweetId
          : tweetId // ignore: cast_nullable_to_non_nullable
              as int,
      likes: null == likes
          ? _value.likes
          : likes // ignore: cast_nullable_to_non_nullable
              as int,
      retweets: null == retweets
          ? _value.retweets
          : retweets // ignore: cast_nullable_to_non_nullable
              as int,
      replies: null == replies
          ? _value.replies
          : replies // ignore: cast_nullable_to_non_nullable
              as int,
      impressions: null == impressions
          ? _value.impressions
          : impressions // ignore: cast_nullable_to_non_nullable
              as int,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TweetAnalyticsImplCopyWith<$Res>
    implements $TweetAnalyticsCopyWith<$Res> {
  factory _$$TweetAnalyticsImplCopyWith(_$TweetAnalyticsImpl value,
          $Res Function(_$TweetAnalyticsImpl) then) =
      __$$TweetAnalyticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int tweetId,
      int likes,
      int retweets,
      int replies,
      int impressions,
      DateTime lastUpdated});
}

/// @nodoc
class __$$TweetAnalyticsImplCopyWithImpl<$Res>
    extends _$TweetAnalyticsCopyWithImpl<$Res, _$TweetAnalyticsImpl>
    implements _$$TweetAnalyticsImplCopyWith<$Res> {
  __$$TweetAnalyticsImplCopyWithImpl(
      _$TweetAnalyticsImpl _value, $Res Function(_$TweetAnalyticsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tweetId = null,
    Object? likes = null,
    Object? retweets = null,
    Object? replies = null,
    Object? impressions = null,
    Object? lastUpdated = null,
  }) {
    return _then(_$TweetAnalyticsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      tweetId: null == tweetId
          ? _value.tweetId
          : tweetId // ignore: cast_nullable_to_non_nullable
              as int,
      likes: null == likes
          ? _value.likes
          : likes // ignore: cast_nullable_to_non_nullable
              as int,
      retweets: null == retweets
          ? _value.retweets
          : retweets // ignore: cast_nullable_to_non_nullable
              as int,
      replies: null == replies
          ? _value.replies
          : replies // ignore: cast_nullable_to_non_nullable
              as int,
      impressions: null == impressions
          ? _value.impressions
          : impressions // ignore: cast_nullable_to_non_nullable
              as int,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TweetAnalyticsImpl implements _TweetAnalytics {
  const _$TweetAnalyticsImpl(
      {required this.id,
      required this.tweetId,
      required this.likes,
      required this.retweets,
      required this.replies,
      required this.impressions,
      required this.lastUpdated});

  factory _$TweetAnalyticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TweetAnalyticsImplFromJson(json);

  @override
  final int id;
  @override
  final int tweetId;
  @override
  final int likes;
  @override
  final int retweets;
  @override
  final int replies;
  @override
  final int impressions;
  @override
  final DateTime lastUpdated;

  @override
  String toString() {
    return 'TweetAnalytics(id: $id, tweetId: $tweetId, likes: $likes, retweets: $retweets, replies: $replies, impressions: $impressions, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TweetAnalyticsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tweetId, tweetId) || other.tweetId == tweetId) &&
            (identical(other.likes, likes) || other.likes == likes) &&
            (identical(other.retweets, retweets) ||
                other.retweets == retweets) &&
            (identical(other.replies, replies) || other.replies == replies) &&
            (identical(other.impressions, impressions) ||
                other.impressions == impressions) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, tweetId, likes, retweets,
      replies, impressions, lastUpdated);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TweetAnalyticsImplCopyWith<_$TweetAnalyticsImpl> get copyWith =>
      __$$TweetAnalyticsImplCopyWithImpl<_$TweetAnalyticsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TweetAnalyticsImplToJson(
      this,
    );
  }
}

abstract class _TweetAnalytics implements TweetAnalytics {
  const factory _TweetAnalytics(
      {required final int id,
      required final int tweetId,
      required final int likes,
      required final int retweets,
      required final int replies,
      required final int impressions,
      required final DateTime lastUpdated}) = _$TweetAnalyticsImpl;

  factory _TweetAnalytics.fromJson(Map<String, dynamic> json) =
      _$TweetAnalyticsImpl.fromJson;

  @override
  int get id;
  @override
  int get tweetId;
  @override
  int get likes;
  @override
  int get retweets;
  @override
  int get replies;
  @override
  int get impressions;
  @override
  DateTime get lastUpdated;
  @override
  @JsonKey(ignore: true)
  _$$TweetAnalyticsImplCopyWith<_$TweetAnalyticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
