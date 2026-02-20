import 'package:flutter_test/flutter_test.dart';
import 'package:legal_village/features/cases/case_service.dart';
import 'package:legal_village/models/case.dart';

void main() {
  group('CaseService', () {
    late CaseService caseService;

    setUp(() {
      caseService = CaseService();
    });

    test('createCase adds case to list', () async {
      final caseItem = await caseService.createCase(
        title: 'Test Case',
        description: 'Test Description',
        category: LegalCategory.housing,
        clientId: 'client1',
      );

      expect(caseItem.title, 'Test Case');
      expect(caseItem.status, CaseStatus.pending);
      expect(caseService.cases.length, 1);
    });

    test('updateCaseStatus changes status', () async {
      final caseItem = await caseService.createCase(
        title: 'Test Case',
        description: 'Test',
        category: LegalCategory.housing,
        clientId: 'client1',
      );

      await caseService.updateCaseStatus(caseItem.id, CaseStatus.active);

      final updated = caseService.getCaseById(caseItem.id);
      expect(updated?.status, CaseStatus.active);
    });

    test('assignLawyer sets lawyer and activates case', () async {
      final caseItem = await caseService.createCase(
        title: 'Test Case',
        description: 'Test',
        category: LegalCategory.housing,
        clientId: 'client1',
      );

      await caseService.assignLawyer(caseItem.id, 'lawyer1');

      final updated = caseService.getCaseById(caseItem.id);
      expect(updated?.lawyerId, 'lawyer1');
      expect(updated?.status, CaseStatus.active);
    });

    test('getCasesByClient filters correctly', () async {
      await caseService.createCase(
        title: 'Case 1',
        description: 'Test',
        category: LegalCategory.housing,
        clientId: 'client1',
      );
      await caseService.createCase(
        title: 'Case 2',
        description: 'Test',
        category: LegalCategory.housing,
        clientId: 'client2',
      );

      final client1Cases = caseService.getCasesByClient('client1');
      expect(client1Cases.length, 1);
      expect(client1Cases.first.title, 'Case 1');
    });
  });
}
