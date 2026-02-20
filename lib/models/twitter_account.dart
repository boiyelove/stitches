import 'package:freezed_annotation/freezed_annotation.dart';

part 'twitter_account.freezed.dart';
part 'twitter_account.g.dart';

@freezed
class TwitterAccount with _$TwitterAccount {
  const factory TwitterAccount({
    required int id,
    required int userId,
    required String twitterUserId,
    required String username,
    required String accessToken,
    required String accessTokenSecret,
    required DateTime createdAt,
  }) = _TwitterAccount;

  factory TwitterAccount.fromJson(Map<String, dynamic> json) =>
      _$TwitterAccountFromJson(json);
}
