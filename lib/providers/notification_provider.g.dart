// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$notificationPluginHash() =>
    r'4e8d487533c757ad590fb9c947f1a8b09a66bcf4';

/// See also [notificationPlugin].
@ProviderFor(notificationPlugin)
final notificationPluginProvider =
    AutoDisposeProvider<FlutterLocalNotificationsPlugin>.internal(
  notificationPlugin,
  name: r'notificationPluginProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationPluginHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef NotificationPluginRef
    = AutoDisposeProviderRef<FlutterLocalNotificationsPlugin>;
String _$notificationServiceHash() =>
    r'666760cbf4461e6d9b12ce170c51a112ab82c110';

/// See also [NotificationService].
@ProviderFor(NotificationService)
final notificationServiceProvider =
    AutoDisposeAsyncNotifierProvider<NotificationService, void>.internal(
  NotificationService.new,
  name: r'notificationServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NotificationService = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
