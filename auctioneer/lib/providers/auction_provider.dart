import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/auction.dart';

part 'auction_provider.g.dart';

class AuctionState {
  final List<Auction> auctions;
  final Auction? selectedAuction;
  final bool isLoading;
  final String? error;

  AuctionState({
    this.auctions = const [],
    this.selectedAuction,
    this.isLoading = false,
    this.error,
  });

  AuctionState copyWith({
    List<Auction>? auctions,
    Auction? selectedAuction,
    bool? isLoading,
    String? error,
  }) {
    return AuctionState(
      auctions: auctions ?? this.auctions,
      selectedAuction: selectedAuction ?? this.selectedAuction,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

@riverpod
class AuctionNotifier extends _$AuctionNotifier {
  @override
  AuctionState build() => AuctionState();

  void setAuctions(List<Auction> auctions) {
    state = state.copyWith(auctions: auctions);
  }

  void setSelectedAuction(Auction? auction) {
    state = state.copyWith(selectedAuction: auction);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  void addAuction(Auction auction) {
    state = state.copyWith(auctions: [auction, ...state.auctions]);
  }

  void updateAuction(Auction auction) {
    final auctions = state.auctions.map((a) => a.id == auction.id ? auction : a).toList();
    state = state.copyWith(
      auctions: auctions,
      selectedAuction: state.selectedAuction?.id == auction.id ? auction : state.selectedAuction,
    );
  }

  void removeAuction(String auctionId) {
    final auctions = state.auctions.where((a) => a.id != auctionId).toList();
    state = state.copyWith(
      auctions: auctions,
      selectedAuction: state.selectedAuction?.id == auctionId ? null : state.selectedAuction,
    );
  }
}
