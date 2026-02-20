import '../models/auction.dart';
import 'api_service.dart';

class AuctionService {
  final ApiService _apiService;

  AuctionService(this._apiService);

  Future<List<Auction>> getAuctions({String? category, int? limit}) async {
    try {
      final response = await _apiService.get('/auctions', queryParameters: {
        if (category != null) 'category': category,
        if (limit != null) 'limit': limit,
      });
      return (response.data as List)
          .map((json) => Auction.fromJson(json))
          .toList();
    } catch (e) {
      throw 'Failed to load auctions: $e';
    }
  }

  Future<Auction> getAuctionById(String id) async {
    try {
      final response = await _apiService.get('/auctions/$id');
      return Auction.fromJson(response.data);
    } catch (e) {
      throw 'Failed to load auction: $e';
    }
  }

  Future<Auction> createAuction(Map<String, dynamic> auctionData) async {
    try {
      final response = await _apiService.post('/auctions', data: auctionData);
      return Auction.fromJson(response.data);
    } catch (e) {
      throw 'Failed to create auction: $e';
    }
  }

  Future<Auction> updateAuction(String id, Map<String, dynamic> auctionData) async {
    try {
      final response = await _apiService.put('/auctions/$id', data: auctionData);
      return Auction.fromJson(response.data);
    } catch (e) {
      throw 'Failed to update auction: $e';
    }
  }

  Future<void> deleteAuction(String id) async {
    try {
      await _apiService.delete('/auctions/$id');
    } catch (e) {
      throw 'Failed to delete auction: $e';
    }
  }

  Future<List<Auction>> searchAuctions(String query) async {
    try {
      final response = await _apiService.get('/auctions/search', queryParameters: {'q': query});
      return (response.data as List)
          .map((json) => Auction.fromJson(json))
          .toList();
    } catch (e) {
      throw 'Failed to search auctions: $e';
    }
  }
}
