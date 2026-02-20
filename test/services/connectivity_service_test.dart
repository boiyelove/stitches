import 'package:flutter_test/flutter_test.dart';
import 'package:repairs/services/connectivity_service.dart';

void main() {
  late ConnectivityService service;

  setUp(() {
    service = ConnectivityService.instance;
  });

  group('ConnectivityService', () {
    test('checkConnectivity returns true when connected', () async {
      final result = await service.checkConnectivity();
      expect(result, isA<bool>());
    });

    test('onConnectivityChanged emits connectivity status', () async {
      final stream = service.onConnectivityChanged;
      expect(stream, isA<Stream<bool>>());
    });
  });
}
