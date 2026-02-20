// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$accountsHash() => r'048d4a0ed6dcf80aedd06b3cc2d131d3edfb0e9f';

/// See also [Accounts].
@ProviderFor(Accounts)
final accountsProvider =
    AutoDisposeAsyncNotifierProvider<Accounts, List<TwitterAccount>>.internal(
  Accounts.new,
  name: r'accountsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$accountsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Accounts = AutoDisposeAsyncNotifier<List<TwitterAccount>>;
String _$activeAccountHash() => r'd64483f02bc97874fb6a67a2f176d1d8d02ee878';

/// See also [ActiveAccount].
@ProviderFor(ActiveAccount)
final activeAccountProvider =
    AutoDisposeNotifierProvider<ActiveAccount, TwitterAccount?>.internal(
  ActiveAccount.new,
  name: r'activeAccountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activeAccountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ActiveAccount = AutoDisposeNotifier<TwitterAccount?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
