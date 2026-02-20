import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/bid.dart';
import '../services/websocket_service.dart';

part 'bid_provider.g.dart';

class BidState {
  final List<Bid> bids;
  final bool isLoading;
  final String? error;

  BidState({
    this.bids = const [],
    this.isLoading = false,
    this.error,
  });

  BidState copyWith({
    List<Bid>? bids,
    bool? isLoading,
    String? error,
  }) {
    return BidState(
      bids: bids ?? this.bids,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

@riverpod
class BidNotifier extends _$BidNotifier {
  final WebSocketService _wsService = WebSocketService();

  @override
  BidState build() {
    final subscription = _wsService.bidStream.listen((data) {
      if (data['event'] == 'bid_placed') {
        final bidData = data['bid'] as Map<String, dynamic>;
        final bid = Bid(
          id: bidData['id'] as String,
          auctionId: bidData['auctionId'] as String,
          bidderId: bidData['bidderId'] as String,
          bidderName: bidData['bidderName'] as String?,
          amount: (bidData['amount'] as num).toDouble(),
          createdAt: DateTime.parse(bidData['timestamp'] as String),
        );
        addBid(bid);
      }
    });
    
    ref.onDispose(() {
      subscription.cancel();
      _wsService.dispose();
    });
    
    return BidState();
  }

  void connectToAuction(String auctionId) {
    _wsService.connect(auctionId);
  }

  void disconnectFromAuction() {
    _wsService.disconnect();
  }

  void setBids(List<Bid> bids) {
    state = state.copyWith(bids: bids);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  void addBid(Bid bid) {
    state = state.copyWith(bids: [bid, ...state.bids]);
  }

  void placeBid(String auctionId, double amount, String bidderId, String bidderName) {
    _wsService.sendBid(auctionId, amount, bidderId, bidderName);
  }


  List<Bid> getBidsForAuction(String auctionId) {
    return state.bids.where((bid) => bid.auctionId == auctionId).toList();
  }
}
