import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/twitter_account.dart';

part 'account_provider.g.dart';

@riverpod
class Accounts extends _$Accounts {
  @override
  List<TwitterAccount> build() {
    return [];
  }

  void setAccounts(List<TwitterAccount> accounts) {
    state = accounts;
  }

  void addAccount(TwitterAccount account) {
    state = [...state, account];
  }

  void removeAccount(int accountId) {
    state = state.where((account) => account.id != accountId).toList();
  }
}

@riverpod
class ActiveAccount extends _$ActiveAccount {
  @override
  TwitterAccount? build() {
    return null;
  }

  void setActiveAccount(TwitterAccount account) {
    state = account;
  }

  void clearActiveAccount() {
    state = null;
  }
}
