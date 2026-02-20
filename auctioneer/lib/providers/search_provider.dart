import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/auction.dart';

part 'search_provider.g.dart';

class SearchState {
  final String searchQuery;
  final List<Auction> searchResults;
  final bool isSearching;

  SearchState({
    this.searchQuery = '',
    this.searchResults = const [],
    this.isSearching = false,
  });

  SearchState copyWith({
    String? searchQuery,
    List<Auction>? searchResults,
    bool? isSearching,
  }) {
    return SearchState(
      searchQuery: searchQuery ?? this.searchQuery,
      searchResults: searchResults ?? this.searchResults,
      isSearching: isSearching ?? this.isSearching,
    );
  }
}

@riverpod
class SearchNotifier extends _$SearchNotifier {
  @override
  SearchState build() => SearchState();

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setSearchResults(List<Auction> results) {
    state = state.copyWith(searchResults: results);
  }

  void setSearching(bool searching) {
    state = state.copyWith(isSearching: searching);
  }

  void clearSearch() {
    state = SearchState();
  }
}
