import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:repairs/services/sync_queue_service.dart';

void main() {
  late SyncQueueService service;

  setUpAll(() async {
    await Hive.initFlutter();
  });

  setUp(() {
    service = SyncQueueService.instance;
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
  });

  group('SyncQueueService', () {
    test('addToQueue adds operation to queue', () async {
      final operation = {'type': 'create', 'entity': 'asset', 'data': <String, dynamic>{}};
      await service.addToQueue(operation);

      final queue = await service.getQueue();
      expect(queue.length, 1);
      expect(queue.first['type'], 'create');
    });

    test('getQueue returns empty list when no operations', () async {
      final queue = await service.getQueue();
      expect(queue, isEmpty);
    });

    test('clearQueue removes all operations', () async {
      await service.addToQueue({'type': 'create'});
      await service.addToQueue({'type': 'update'});

      await service.clearQueue();

      final queue = await service.getQueue();
      expect(queue, isEmpty);
    });

    test('removeFromQueue removes specific operation', () async {
      await service.addToQueue({'type': 'create'});
      await service.addToQueue({'type': 'update'});

      await service.removeFromQueue(0);

      final queue = await service.getQueue();
      expect(queue.length, 1);
      expect(queue.first['type'], 'update');
    });
  });
}
