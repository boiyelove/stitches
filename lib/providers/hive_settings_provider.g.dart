// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$settingsBoxHash() => r'7e6f161bbaf8c27cfe996bb8e2c74a0bbf370732';

/// See also [settingsBox].
@ProviderFor(settingsBox)
final settingsBoxProvider = AutoDisposeFutureProvider<Box<String>>.internal(
  settingsBox,
  name: r'settingsBoxProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$settingsBoxHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef SettingsBoxRef = AutoDisposeFutureProviderRef<Box<String>>;
String _$hiveSettingsHash() => r'3719a8cc1e0f24da302260228595beea5000aa7e';

/// See also [HiveSettings].
@ProviderFor(HiveSettings)
final hiveSettingsProvider =
    AutoDisposeAsyncNotifierProvider<HiveSettings, UserSettings>.internal(
  HiveSettings.new,
  name: r'hiveSettingsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$hiveSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$HiveSettings = AutoDisposeAsyncNotifier<UserSettings>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
