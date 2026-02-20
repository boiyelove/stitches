import 'package:hive_flutter/hive_flutter.dart';

class SyncQueueService {
  SyncQueueService._init();

  static final SyncQueueService instance = SyncQueueService._init();
  static const String _boxName = 'sync_queue';
  static const String _queueKey = 'operations';

  Box<dynamic>? _box;

  Future<Box<dynamic>> get box async {
    _box ??= await Hive.openBox(_boxName);
    return _box!;
  }

  Future<void> addToQueue(Map<String, dynamic> operation) async {
    final b = await box;
    final queue = await getQueue();
    queue.add(operation);
    await b.put(_queueKey, queue);
  }

  Future<List<Map<String, dynamic>>> getQueue() async {
    final b = await box;
    final dynamic queueData = b.get(_queueKey);
    if (queueData == null) return [];
    final List<dynamic> decoded = queueData as List<dynamic>;
    return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> clearQueue() async {
    final b = await box;
    await b.delete(_queueKey);
  }

  Future<void> removeFromQueue(int index) async {
    final b = await box;
    final queue = await getQueue();
    if (index < queue.length) {
      queue.removeAt(index);
      await b.put(_queueKey, queue);
    }
  }

  Future<void> removeMultiple(List<int> indices) async {
    final b = await box;
    final queue = await getQueue();
    final sortedIndices = indices.toList()..sort((a, b) => b.compareTo(a));
    for (final index in sortedIndices) {
      if (index < queue.length) {
        queue.removeAt(index);
      }
    }
    await b.put(_queueKey, queue);
  }
}
