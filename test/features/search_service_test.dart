import 'package:flutter_test/flutter_test.dart';
import 'package:legal_village/features/search/search_service.dart';
import 'package:legal_village/models/case.dart';

void main() {
  group('SearchService', () {
    late SearchService searchService;
    late List<Case> testCases;

    setUp(() {
      searchService = SearchService();
      testCases = [
        Case(
          id: '1',
          title: 'Eviction Notice',
          description: 'Landlord dispute',
          category: LegalCategory.housing,
          status: CaseStatus.pending,
          clientId: 'client1',
          createdAt: DateTime.now(),
        ),
        Case(
          id: '2',
          title: 'Employment Contract',
          description: 'Contract review',
          category: LegalCategory.employment,
          status: CaseStatus.active,
          clientId: 'client1',
          createdAt: DateTime.now(),
        ),
      ];
    });

    test('empty query returns all cases', () {
      final results = searchService.searchCases(testCases, '');
      expect(results.length, 2);
    });

    test('search by title works', () {
      final results = searchService.searchCases(testCases, 'eviction');
      expect(results.length, 1);
      expect(results.first.title, 'Eviction Notice');
    });

    test('search by description works', () {
      final results = searchService.searchCases(testCases, 'landlord');
      expect(results.length, 1);
      expect(results.first.description, 'Landlord dispute');
    });

    test('search by category works', () {
      final results = searchService.searchCases(testCases, 'housing');
      expect(results.length, 1);
      expect(results.first.category, LegalCategory.housing);
    });

    test('search is case insensitive', () {
      final results = searchService.searchCases(testCases, 'EVICTION');
      expect(results.length, 1);
    });

    test('no match returns empty list', () {
      final results = searchService.searchCases(testCases, 'nonexistent');
      expect(results.length, 0);
    });
  });
}
