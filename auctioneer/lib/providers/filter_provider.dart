import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/category.dart' as models;
import '../models/auction.dart';
import 'auction_provider.dart';

part 'filter_provider.g.dart';

class FilterState {
  final models.Category? selectedCategory;
  final double? minPrice;
  final double? maxPrice;
  final String sortBy;
  final List<String> selectedCategories;
  final String? condition;
  final String? location;
  final bool? freeShipping;

  FilterState({
    this.selectedCategory,
    this.minPrice,
    this.maxPrice,
    this.sortBy = 'endingSoon',
    this.selectedCategories = const [],
    this.condition,
    this.location,
    this.freeShipping,
  });

  FilterState copyWith({
    models.Category? selectedCategory,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
    List<String>? selectedCategories,
    String? condition,
    String? location,
    bool? freeShipping,
  }) {
    return FilterState(
      selectedCategory: selectedCategory ?? this.selectedCategory,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      sortBy: sortBy ?? this.sortBy,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      condition: condition ?? this.condition,
      location: location ?? this.location,
      freeShipping: freeShipping ?? this.freeShipping,
    );
  }

  bool get hasActiveFilters =>
      selectedCategory != null ||
      minPrice != null ||
      maxPrice != null ||
      selectedCategories.isNotEmpty ||
      condition != null ||
      location != null ||
      freeShipping != null;

  int get filterCount {
    int count = 0;
    if (selectedCategory != null && selectedCategory!.name != 'All') count++;
    if (minPrice != null || maxPrice != null) count++;
    if (selectedCategories.isNotEmpty) count++;
    if (condition != null) count++;
    if (location != null) count++;
    if (freeShipping == true) count++;
    return count;
  }
}

@riverpod
class FilterNotifier extends _$FilterNotifier {
  @override
  FilterState build() => FilterState();

  void setCategory(models.Category? category) {
    state = state.copyWith(selectedCategory: category);
  }

  void setPriceRange(double? min, double? max) {
    state = state.copyWith(minPrice: min, maxPrice: max);
  }

  void setSortBy(String sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  void setSelectedCategories(List<String> categories) {
    state = state.copyWith(selectedCategories: categories);
  }

  void setCondition(String? condition) {
    state = state.copyWith(condition: condition);
  }

  void setLocation(String? location) {
    state = state.copyWith(location: location);
  }

  void setFreeShipping(bool? freeShipping) {
    state = state.copyWith(freeShipping: freeShipping);
  }

  void clearFilters() {
    state = FilterState(sortBy: state.sortBy);
  }
}

@riverpod
List<Auction> filteredAuctions(Ref ref) {
  final auctions = ref.watch(auctionNotifierProvider).auctions;
  final filterState = ref.watch(filterNotifierProvider);
  
  var filtered = auctions.where((a) {
    if (filterState.selectedCategory != null && filterState.selectedCategory!.name != 'All') {
      if (a.category.id != filterState.selectedCategory!.id) return false;
    }
    if (filterState.minPrice != null && a.currentBid < filterState.minPrice!) return false;
    if (filterState.maxPrice != null && a.currentBid > filterState.maxPrice!) return false;
    return true;
  }).toList();

  switch (filterState.sortBy) {
    case 'endingSoon':
      filtered.sort((a, b) => a.endTime.compareTo(b.endTime));
      break;
    case 'newlyListed':
      filtered.sort((a, b) => b.startTime.compareTo(a.startTime));
      break;
    case 'priceLowToHigh':
      filtered.sort((a, b) => a.currentBid.compareTo(b.currentBid));
      break;
    case 'priceHighToLow':
      filtered.sort((a, b) => b.currentBid.compareTo(a.currentBid));
      break;
    case 'mostBids':
      filtered.sort((a, b) => b.bidCount.compareTo(a.bidCount));
      break;
  }

  return filtered;
}
