// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$accountsHash() => r'645389809167e6ae888e0092c5972615adb351bf';

/// See also [Accounts].
@ProviderFor(Accounts)
final accountsProvider =
    AutoDisposeNotifierProvider<Accounts, List<TwitterAccount>>.internal(
  Accounts.new,
  name: r'accountsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$accountsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Accounts = AutoDisposeNotifier<List<TwitterAccount>>;
String _$activeAccountHash() => r'1ddafd04e1ac8c1f60ae920480d6117bb96c5904';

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
