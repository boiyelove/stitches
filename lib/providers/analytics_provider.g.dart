// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tweetAnalyticsHash() => r'6423964cf5cbf2c6708570be57e4f10ef07db9f0';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [tweetAnalytics].
@ProviderFor(tweetAnalytics)
const tweetAnalyticsProvider = TweetAnalyticsFamily();

/// See also [tweetAnalytics].
class TweetAnalyticsFamily extends Family<AsyncValue<Map<String, dynamic>>> {
  /// See also [tweetAnalytics].
  const TweetAnalyticsFamily();

  /// See also [tweetAnalytics].
  TweetAnalyticsProvider call(
    int tweetId,
  ) {
    return TweetAnalyticsProvider(
      tweetId,
    );
  }

  @override
  TweetAnalyticsProvider getProviderOverride(
    covariant TweetAnalyticsProvider provider,
  ) {
    return call(
      provider.tweetId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'tweetAnalyticsProvider';
}

/// See also [tweetAnalytics].
class TweetAnalyticsProvider
    extends AutoDisposeFutureProvider<Map<String, dynamic>> {
  /// See also [tweetAnalytics].
  TweetAnalyticsProvider(
    int tweetId,
  ) : this._internal(
          (ref) => tweetAnalytics(
            ref as TweetAnalyticsRef,
            tweetId,
          ),
          from: tweetAnalyticsProvider,
          name: r'tweetAnalyticsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$tweetAnalyticsHash,
          dependencies: TweetAnalyticsFamily._dependencies,
          allTransitiveDependencies:
              TweetAnalyticsFamily._allTransitiveDependencies,
          tweetId: tweetId,
        );

  TweetAnalyticsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.tweetId,
  }) : super.internal();

  final int tweetId;

  @override
  Override overrideWith(
    FutureOr<Map<String, dynamic>> Function(TweetAnalyticsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: TweetAnalyticsProvider._internal(
        (ref) => create(ref as TweetAnalyticsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        tweetId: tweetId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<String, dynamic>> createElement() {
    return _TweetAnalyticsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TweetAnalyticsProvider && other.tweetId == tweetId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, tweetId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin TweetAnalyticsRef on AutoDisposeFutureProviderRef<Map<String, dynamic>> {
  /// The parameter `tweetId` of this provider.
  int get tweetId;
}

class _TweetAnalyticsProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, dynamic>>
    with TweetAnalyticsRef {
  _TweetAnalyticsProviderElement(super.provider);

  @override
  int get tweetId => (origin as TweetAnalyticsProvider).tweetId;
}

String _$audienceDataHash() => r'4152f8a716f68ea3383dd1bfb2719a9d7162e2af';

/// See also [audienceData].
@ProviderFor(audienceData)
final audienceDataProvider =
    AutoDisposeFutureProvider<Map<String, dynamic>>.internal(
  audienceData,
  name: r'audienceDataProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$audienceDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AudienceDataRef = AutoDisposeFutureProviderRef<Map<String, dynamic>>;
String _$analyticsSummaryProviderHash() =>
    r'1a380bc40e8bed1fab15e5d71e73152afd25ceb1';

/// See also [AnalyticsSummaryProvider].
@ProviderFor(AnalyticsSummaryProvider)
final analyticsSummaryProviderProvider = AutoDisposeAsyncNotifierProvider<
    AnalyticsSummaryProvider, AnalyticsSummary>.internal(
  AnalyticsSummaryProvider.new,
  name: r'analyticsSummaryProviderProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$analyticsSummaryProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AnalyticsSummaryProvider = AutoDisposeAsyncNotifier<AnalyticsSummary>;
String _$analyticsHash() => r'f5e479beb69ca39839031a7ac1431f5d3e0999f4';

/// See also [Analytics].
@ProviderFor(Analytics)
final analyticsProvider =
    AutoDisposeAsyncNotifierProvider<Analytics, Map<String, dynamic>>.internal(
  Analytics.new,
  name: r'analyticsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$analyticsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Analytics = AutoDisposeAsyncNotifier<Map<String, dynamic>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
