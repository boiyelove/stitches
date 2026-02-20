// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$filteredAuctionsHash() => r'56b2d0685a9057a2825ecbb3ca22ff5cd8f9a2ce';

/// See also [filteredAuctions].
@ProviderFor(filteredAuctions)
final filteredAuctionsProvider = AutoDisposeProvider<List<Auction>>.internal(
  filteredAuctions,
  name: r'filteredAuctionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredAuctionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FilteredAuctionsRef = AutoDisposeProviderRef<List<Auction>>;
String _$filterNotifierHash() => r'f04acf2c0945b3cd67cace021a9b6563ea379be2';

/// See also [FilterNotifier].
@ProviderFor(FilterNotifier)
final filterNotifierProvider =
    AutoDisposeNotifierProvider<FilterNotifier, FilterState>.internal(
      FilterNotifier.new,
      name: r'filterNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$filterNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FilterNotifier = AutoDisposeNotifier<FilterState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
