import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/case.dart';
import '../cases/case_service.dart';

class SearchService {
  List<Case> searchCases(List<Case> cases, String query) {
    if (query.isEmpty) return cases;
    
    final lowerQuery = query.toLowerCase();
    return cases.where((c) {
      return c.title.toLowerCase().contains(lowerQuery) ||
             c.description.toLowerCase().contains(lowerQuery) ||
             _getCategoryName(c.category).toLowerCase().contains(lowerQuery);
    }).toList();
  }

  String _getCategoryName(LegalCategory category) {
    return switch (category) {
      LegalCategory.familyLaw => 'Family Law',
      LegalCategory.immigration => 'Immigration',
      LegalCategory.housing => 'Housing',
      LegalCategory.employment => 'Employment',
      LegalCategory.criminal => 'Criminal',
      LegalCategory.civil => 'Civil',
    };
  }
}

final searchServiceProvider = Provider<SearchService>((ref) => SearchService());

class SearchQueryNotifier extends StateNotifier<String> {
  SearchQueryNotifier() : super('');

  void updateQuery(String query) {
    state = query;
  }

  void clear() {
    state = '';
  }
}

final searchQueryProvider = StateNotifierProvider<SearchQueryNotifier, String>((ref) {
  return SearchQueryNotifier();
});

final filteredCasesProvider = Provider<List<Case>>((ref) {
  final cases = ref.watch(caseListProvider);
  final query = ref.watch(searchQueryProvider);
  final searchService = ref.watch(searchServiceProvider);
  
  return searchService.searchCases(cases, query);
});
