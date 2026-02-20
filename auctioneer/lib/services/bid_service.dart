import '../models/bid.dart';
import 'api_service.dart';

class BidService {
  final ApiService _apiService;

  BidService(this._apiService);

  Future<Bid> placeBid(String auctionId, double amount) async {
    try {
      final response = await _apiService.post('/bids', data: {
        'auctionId': auctionId,
        'amount': amount,
      });
      return Bid.fromJson(response.data);
    } catch (e) {
      throw 'Failed to place bid: $e';
    }
  }

  Future<List<Bid>> getBidsForAuction(String auctionId) async {
    try {
      final response = await _apiService.get('/auctions/$auctionId/bids');
      return (response.data as List)
          .map((json) => Bid.fromJson(json))
          .toList();
    } catch (e) {
      throw 'Failed to load bids: $e';
    }
  }

  Future<List<Bid>> getUserBids(String userId) async {
    try {
      final response = await _apiService.get('/users/$userId/bids');
      return (response.data as List)
          .map((json) => Bid.fromJson(json))
          .toList();
    } catch (e) {
      throw 'Failed to load user bids: $e';
    }
  }
}
