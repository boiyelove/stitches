// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'twitter_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TwitterAccountImpl _$$TwitterAccountImplFromJson(Map<String, dynamic> json) =>
    _$TwitterAccountImpl(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      twitterUserId: json['twitterUserId'] as String,
      username: json['username'] as String,
      accessToken: json['accessToken'] as String,
      accessTokenSecret: json['accessTokenSecret'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$TwitterAccountImplToJson(
        _$TwitterAccountImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'twitterUserId': instance.twitterUserId,
      'username': instance.username,
      'accessToken': instance.accessToken,
      'accessTokenSecret': instance.accessTokenSecret,
      'createdAt': instance.createdAt.toIso8601String(),
    };
