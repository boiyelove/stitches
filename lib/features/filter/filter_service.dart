import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/case.dart';
import '../cases/case_service.dart';

enum SortBy { dateNewest, dateOldest, titleAZ, titleZA, status }

class FilterOptions {
  final List<CaseStatus> statuses;
  final List<LegalCategory> categories;
  final SortBy sortBy;

  const FilterOptions({
    this.statuses = const [],
    this.categories = const [],
    this.sortBy = SortBy.dateNewest,
  });

  FilterOptions copyWith({
    List<CaseStatus>? statuses,
    List<LegalCategory>? categories,
    SortBy? sortBy,
  }) {
    return FilterOptions(
      statuses: statuses ?? this.statuses,
      categories: categories ?? this.categories,
      sortBy: sortBy ?? this.sortBy,
    );
  }
}

class FilterService {
  List<Case> filterAndSort(List<Case> cases, FilterOptions options) {
    var filtered = cases;

    if (options.statuses.isNotEmpty) {
      filtered = filtered.where((c) => options.statuses.contains(c.status)).toList();
    }

    if (options.categories.isNotEmpty) {
      filtered = filtered.where((c) => options.categories.contains(c.category)).toList();
    }

    return _sortCases(filtered, options.sortBy);
  }

  List<Case> _sortCases(List<Case> cases, SortBy sortBy) {
    final sorted = List<Case>.from(cases);
    
    switch (sortBy) {
      case SortBy.dateNewest:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case SortBy.dateOldest:
        sorted.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      case SortBy.titleAZ:
        sorted.sort((a, b) => a.title.compareTo(b.title));
      case SortBy.titleZA:
        sorted.sort((a, b) => b.title.compareTo(a.title));
      case SortBy.status:
        sorted.sort((a, b) => a.status.index.compareTo(b.status.index));
    }

    return sorted;
  }
}

final filterServiceProvider = Provider<FilterService>((ref) => FilterService());

class FilterOptionsNotifier extends StateNotifier<FilterOptions> {
  FilterOptionsNotifier() : super(const FilterOptions());

  void updateStatuses(List<CaseStatus> statuses) {
    state = state.copyWith(statuses: statuses);
  }

  void updateCategories(List<LegalCategory> categories) {
    state = state.copyWith(categories: categories);
  }

  void updateSortBy(SortBy sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  void reset() {
    state = const FilterOptions();
  }
}

final filterOptionsProvider = StateNotifierProvider<FilterOptionsNotifier, FilterOptions>((ref) {
  return FilterOptionsNotifier();
});

final filteredAndSortedCasesProvider = Provider<List<Case>>((ref) {
  final cases = ref.watch(caseListProvider);
  final options = ref.watch(filterOptionsProvider);
  final filterService = ref.watch(filterServiceProvider);
  
  return filterService.filterAndSort(cases, options);
});
