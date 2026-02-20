import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/sync_queue_service.dart';

final syncQueueServiceProvider = Provider<SyncQueueService>((ref) {
  return SyncQueueService.instance;
});

final syncQueueProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final service = ref.read(syncQueueServiceProvider);
  return await service.getQueue();
});
