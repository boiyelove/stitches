import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/twitter_account.dart';

part 'accounts_provider.g.dart';

@riverpod
class Accounts extends _$Accounts {
  @override
  Future<List<TwitterAccount>> build() async {
    // Mock accounts for now
    return [
      TwitterAccount(
        id: 1,
        userId: 1,
        twitterUserId: '123456',
        username: 'jessicaw',
        accessToken: 'token1',
        accessTokenSecret: 'secret1',
        createdAt: DateTime.now(),
      ),
      TwitterAccount(
        id: 2,
        userId: 1,
        twitterUserId: '789012',
        username: 'johndoe',
        accessToken: 'token2',
        accessTokenSecret: 'secret2',
        createdAt: DateTime.now(),
      ),
    ];
  }

  Future<void> addAccount(TwitterAccount account) async {
    state = await AsyncValue.guard(() async {
      final accounts = await future;
      return [...accounts, account];
    });
  }

  Future<void> removeAccount(int accountId) async {
    state = await AsyncValue.guard(() async {
      final accounts = await future;
      return accounts.where((a) => a.id != accountId).toList();
    });
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

@riverpod
class ActiveAccount extends _$ActiveAccount {
  @override
  TwitterAccount? build() {
    // Set first account as active by default
    final accountsAsync = ref.watch(accountsProvider);
    return accountsAsync.whenOrNull(
      data: (accounts) => accounts.isNotEmpty ? accounts.first : null,
    );
  }

  void setActiveAccount(TwitterAccount account) {
    state = account;
  }

  void clearActiveAccount() {
    state = null;
  }
}
