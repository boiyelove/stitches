import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/connectivity_service.dart';

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService.instance;
});

final connectivityProvider = StreamProvider<bool>((ref) {
  final service = ref.read(connectivityServiceProvider);
  return service.onConnectivityChanged;
});

final isOnlineProvider = FutureProvider<bool>((ref) async {
  final service = ref.read(connectivityServiceProvider);
  return await service.checkConnectivity();
});
