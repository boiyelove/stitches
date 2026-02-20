// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_queue_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$queueBoxHash() => r'520846d6829798ec6621a844d0cd58f07dc91649';

/// See also [queueBox].
@ProviderFor(queueBox)
final queueBoxProvider =
    AutoDisposeFutureProvider<Box<QueuedTweetModel>>.internal(
  queueBox,
  name: r'queueBoxProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$queueBoxHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef QueueBoxRef = AutoDisposeFutureProviderRef<Box<QueuedTweetModel>>;
String _$tweetQueueHash() => r'dfc64791990b1e4b153819e1dba7fb4f644f7b78';

/// See also [TweetQueue].
@ProviderFor(TweetQueue)
final tweetQueueProvider = AutoDisposeAsyncNotifierProvider<TweetQueue,
    List<QueuedTweetModel>>.internal(
  TweetQueue.new,
  name: r'tweetQueueProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$tweetQueueHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TweetQueue = AutoDisposeAsyncNotifier<List<QueuedTweetModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
