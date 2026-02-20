import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  WebSocketChannel? _channel;
  final _bidController = StreamController<Map<String, dynamic>>.broadcast();
  
  // Use localhost for iOS simulator, 10.0.2.2 for Android emulator
  static const String wsUrl = 'ws://localhost:3000';
  
  Stream<Map<String, dynamic>> get bidStream => _bidController.stream;
  
  void connect(String auctionId) {
    try {
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));
      
      _channel!.stream.listen(
        (message) {
          final data = jsonDecode(message as String) as Map<String, dynamic>;
          _bidController.add(data);
        },
        onError: (error) {
          _bidController.addError(error);
        },
      );
      
      // Join auction room
      _channel!.sink.add(jsonEncode({
        'event': 'join_auction',
        'auctionId': auctionId,
      }));
    } catch (e) {
      _bidController.addError(e);
    }
  }
  
  void sendBid(String auctionId, double amount, String bidderId, String bidderName) {
    if (_channel != null) {
      final bidData = {
        'event': 'place_bid',
        'auctionId': auctionId,
        'amount': amount,
        'bidderId': bidderId,
        'bidderName': bidderName,
      };
      _channel!.sink.add(jsonEncode(bidData));
    }
  }
  
  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }
  
  void dispose() {
    disconnect();
    _bidController.close();
  }
}
