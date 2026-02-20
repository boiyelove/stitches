// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_draft_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$draftsBoxHash() => r'ca1bf76490c7f41daa20f0503025fd826c34da75';

/// See also [draftsBox].
@ProviderFor(draftsBox)
final draftsBoxProvider = AutoDisposeFutureProvider<Box<DraftModel>>.internal(
  draftsBox,
  name: r'draftsBoxProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$draftsBoxHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef DraftsBoxRef = AutoDisposeFutureProviderRef<Box<DraftModel>>;
String _$hiveDraftsHash() => r'd50f5fbcad14f7e1de1c08226a0efb12f6d34743';

/// See also [HiveDrafts].
@ProviderFor(HiveDrafts)
final hiveDraftsProvider =
    AutoDisposeAsyncNotifierProvider<HiveDrafts, List<DraftModel>>.internal(
  HiveDrafts.new,
  name: r'hiveDraftsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$hiveDraftsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$HiveDrafts = AutoDisposeAsyncNotifier<List<DraftModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
