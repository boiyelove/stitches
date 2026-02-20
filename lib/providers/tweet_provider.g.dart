// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tweet_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tweetsHash() => r'ce3d18223afaf46272530305b09c83fb315d438c';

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

abstract class _$Tweets extends BuildlessAutoDisposeAsyncNotifier<List<Tweet>> {
  late final int? accountId;

  FutureOr<List<Tweet>> build({
    int? accountId,
  });
}

/// See also [Tweets].
@ProviderFor(Tweets)
const tweetsProvider = TweetsFamily();

/// See also [Tweets].
class TweetsFamily extends Family<AsyncValue<List<Tweet>>> {
  /// See also [Tweets].
  const TweetsFamily();

  /// See also [Tweets].
  TweetsProvider call({
    int? accountId,
  }) {
    return TweetsProvider(
      accountId: accountId,
    );
  }

  @override
  TweetsProvider getProviderOverride(
    covariant TweetsProvider provider,
  ) {
    return call(
      accountId: provider.accountId,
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
  String? get name => r'tweetsProvider';
}

/// See also [Tweets].
class TweetsProvider
    extends AutoDisposeAsyncNotifierProviderImpl<Tweets, List<Tweet>> {
  /// See also [Tweets].
  TweetsProvider({
    int? accountId,
  }) : this._internal(
          () => Tweets()..accountId = accountId,
          from: tweetsProvider,
          name: r'tweetsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$tweetsHash,
          dependencies: TweetsFamily._dependencies,
          allTransitiveDependencies: TweetsFamily._allTransitiveDependencies,
          accountId: accountId,
        );

  TweetsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.accountId,
  }) : super.internal();

  final int? accountId;

  @override
  FutureOr<List<Tweet>> runNotifierBuild(
    covariant Tweets notifier,
  ) {
    return notifier.build(
      accountId: accountId,
    );
  }

  @override
  Override overrideWith(Tweets Function() create) {
    return ProviderOverride(
      origin: this,
      override: TweetsProvider._internal(
        () => create()..accountId = accountId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        accountId: accountId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<Tweets, List<Tweet>> createElement() {
    return _TweetsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TweetsProvider && other.accountId == accountId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, accountId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin TweetsRef on AutoDisposeAsyncNotifierProviderRef<List<Tweet>> {
  /// The parameter `accountId` of this provider.
  int? get accountId;
}

class _TweetsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<Tweets, List<Tweet>>
    with TweetsRef {
  _TweetsProviderElement(super.provider);

  @override
  int? get accountId => (origin as TweetsProvider).accountId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
