// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preset_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$presetServiceHash() => r'c44565d4927b48df0f3ef145e948d58a12dc821c';

/// See also [presetService].
@ProviderFor(presetService)
final presetServiceProvider = AutoDisposeProvider<PresetService>.internal(
  presetService,
  name: r'presetServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$presetServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PresetServiceRef = AutoDisposeProviderRef<PresetService>;
String _$presetListHash() => r'4c86b3819e282c83a7808060acb577aba20f8e3b';

/// See also [PresetList].
@ProviderFor(PresetList)
final presetListProvider =
    AutoDisposeAsyncNotifierProvider<PresetList, List<SchedulePreset>>.internal(
  PresetList.new,
  name: r'presetListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$presetListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PresetList = AutoDisposeAsyncNotifier<List<SchedulePreset>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
