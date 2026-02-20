// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tweet_composer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TweetComposerState {
  String get content => throw _privateConstructorUsedError;
  int get characterCount => throw _privateConstructorUsedError;
  List<String> get imagePaths => throw _privateConstructorUsedError;
  DateTime? get scheduledTime => throw _privateConstructorUsedError;
  bool get isScheduled => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TweetComposerStateCopyWith<TweetComposerState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TweetComposerStateCopyWith<$Res> {
  factory $TweetComposerStateCopyWith(
          TweetComposerState value, $Res Function(TweetComposerState) then) =
      _$TweetComposerStateCopyWithImpl<$Res, TweetComposerState>;
  @useResult
  $Res call(
      {String content,
      int characterCount,
      List<String> imagePaths,
      DateTime? scheduledTime,
      bool isScheduled,
      bool isLoading,
      String? error});
}

/// @nodoc
class _$TweetComposerStateCopyWithImpl<$Res, $Val extends TweetComposerState>
    implements $TweetComposerStateCopyWith<$Res> {
  _$TweetComposerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? characterCount = null,
    Object? imagePaths = null,
    Object? scheduledTime = freezed,
    Object? isScheduled = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      characterCount: null == characterCount
          ? _value.characterCount
          : characterCount // ignore: cast_nullable_to_non_nullable
              as int,
      imagePaths: null == imagePaths
          ? _value.imagePaths
          : imagePaths // ignore: cast_nullable_to_non_nullable
              as List<String>,
      scheduledTime: freezed == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isScheduled: null == isScheduled
          ? _value.isScheduled
          : isScheduled // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TweetComposerStateImplCopyWith<$Res>
    implements $TweetComposerStateCopyWith<$Res> {
  factory _$$TweetComposerStateImplCopyWith(_$TweetComposerStateImpl value,
          $Res Function(_$TweetComposerStateImpl) then) =
      __$$TweetComposerStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String content,
      int characterCount,
      List<String> imagePaths,
      DateTime? scheduledTime,
      bool isScheduled,
      bool isLoading,
      String? error});
}

/// @nodoc
class __$$TweetComposerStateImplCopyWithImpl<$Res>
    extends _$TweetComposerStateCopyWithImpl<$Res, _$TweetComposerStateImpl>
    implements _$$TweetComposerStateImplCopyWith<$Res> {
  __$$TweetComposerStateImplCopyWithImpl(_$TweetComposerStateImpl _value,
      $Res Function(_$TweetComposerStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? characterCount = null,
    Object? imagePaths = null,
    Object? scheduledTime = freezed,
    Object? isScheduled = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_$TweetComposerStateImpl(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      characterCount: null == characterCount
          ? _value.characterCount
          : characterCount // ignore: cast_nullable_to_non_nullable
              as int,
      imagePaths: null == imagePaths
          ? _value._imagePaths
          : imagePaths // ignore: cast_nullable_to_non_nullable
              as List<String>,
      scheduledTime: freezed == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isScheduled: null == isScheduled
          ? _value.isScheduled
          : isScheduled // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$TweetComposerStateImpl implements _TweetComposerState {
  const _$TweetComposerStateImpl(
      {this.content = '',
      this.characterCount = 0,
      final List<String> imagePaths = const [],
      this.scheduledTime,
      this.isScheduled = false,
      this.isLoading = false,
      this.error})
      : _imagePaths = imagePaths;

  @override
  @JsonKey()
  final String content;
  @override
  @JsonKey()
  final int characterCount;
  final List<String> _imagePaths;
  @override
  @JsonKey()
  List<String> get imagePaths {
    if (_imagePaths is EqualUnmodifiableListView) return _imagePaths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imagePaths);
  }

  @override
  final DateTime? scheduledTime;
  @override
  @JsonKey()
  final bool isScheduled;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;

  @override
  String toString() {
    return 'TweetComposerState(content: $content, characterCount: $characterCount, imagePaths: $imagePaths, scheduledTime: $scheduledTime, isScheduled: $isScheduled, isLoading: $isLoading, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TweetComposerStateImpl &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.characterCount, characterCount) ||
                other.characterCount == characterCount) &&
            const DeepCollectionEquality()
                .equals(other._imagePaths, _imagePaths) &&
            (identical(other.scheduledTime, scheduledTime) ||
                other.scheduledTime == scheduledTime) &&
            (identical(other.isScheduled, isScheduled) ||
                other.isScheduled == isScheduled) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      content,
      characterCount,
      const DeepCollectionEquality().hash(_imagePaths),
      scheduledTime,
      isScheduled,
      isLoading,
      error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TweetComposerStateImplCopyWith<_$TweetComposerStateImpl> get copyWith =>
      __$$TweetComposerStateImplCopyWithImpl<_$TweetComposerStateImpl>(
          this, _$identity);
}

abstract class _TweetComposerState implements TweetComposerState {
  const factory _TweetComposerState(
      {final String content,
      final int characterCount,
      final List<String> imagePaths,
      final DateTime? scheduledTime,
      final bool isScheduled,
      final bool isLoading,
      final String? error}) = _$TweetComposerStateImpl;

  @override
  String get content;
  @override
  int get characterCount;
  @override
  List<String> get imagePaths;
  @override
  DateTime? get scheduledTime;
  @override
  bool get isScheduled;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  @JsonKey(ignore: true)
  _$$TweetComposerStateImplCopyWith<_$TweetComposerStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
