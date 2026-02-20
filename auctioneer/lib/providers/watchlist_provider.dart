import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'watchlist_provider.g.dart';

class WatchlistState {
  final List<String> auctionIds;
  final bool isLoading;

  WatchlistState({
    this.auctionIds = const [],
    this.isLoading = false,
  });

  WatchlistState copyWith({
    List<String>? auctionIds,
    bool? isLoading,
  }) {
    return WatchlistState(
      auctionIds: auctionIds ?? this.auctionIds,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  bool isInWatchlist(String auctionId) => auctionIds.contains(auctionId);
}

@riverpod
class WatchlistNotifier extends _$WatchlistNotifier {
  @override
  WatchlistState build() => WatchlistState();

  void addToWatchlist(String auctionId) {
    if (!state.auctionIds.contains(auctionId)) {
      state = state.copyWith(auctionIds: [...state.auctionIds, auctionId]);
    }
  }

  void removeFromWatchlist(String auctionId) {
    state = state.copyWith(
      auctionIds: state.auctionIds.where((id) => id != auctionId).toList(),
    );
  }

  void toggleWatchlist(String auctionId) {
    if (state.isInWatchlist(auctionId)) {
      removeFromWatchlist(auctionId);
    } else {
      addToWatchlist(auctionId);
    }
  }
}
