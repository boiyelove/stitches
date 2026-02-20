import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/case.dart';

class CaseService {
  final List<Case> _cases = [];

  List<Case> get cases => _cases;

  Future<Case> createCase({
    required String title,
    required String description,
    required LegalCategory category,
    required String clientId,
    List<String> documentIds = const [],
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final newCase = Case(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      category: category,
      status: CaseStatus.pending,
      clientId: clientId,
      createdAt: DateTime.now(),
      documentIds: documentIds,
    );

    _cases.add(newCase);
    return newCase;
  }

  Future<void> updateCaseStatus(String caseId, CaseStatus status) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1) {
      _cases[index] = _cases[index].copyWith(
        status: status,
        updatedAt: DateTime.now(),
      );
    }
  }

  Future<void> assignLawyer(String caseId, String lawyerId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1) {
      _cases[index] = _cases[index].copyWith(
        lawyerId: lawyerId,
        status: CaseStatus.active,
        updatedAt: DateTime.now(),
      );
    }
  }

  List<Case> getCasesByClient(String clientId) {
    return _cases.where((c) => c.clientId == clientId).toList();
  }

  List<Case> getCasesByLawyer(String lawyerId) {
    return _cases.where((c) => c.lawyerId == lawyerId).toList();
  }

  List<Case> getCasesByStatus(CaseStatus status) {
    return _cases.where((c) => c.status == status).toList();
  }

  Case? getCaseById(String id) {
    try {
      return _cases.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }
}

final caseServiceProvider = Provider<CaseService>((ref) {
  return CaseService();
});

class CaseListNotifier extends StateNotifier<List<Case>> {
  CaseListNotifier(this.ref) : super([]);

  final Ref ref;

  Future<void> loadCases() async {
    state = ref.read(caseServiceProvider).cases;
  }

  Future<void> createCase({
    required String title,
    required String description,
    required LegalCategory category,
    required String clientId,
    List<String> documentIds = const [],
  }) async {
    await ref.read(caseServiceProvider).createCase(
          title: title,
          description: description,
          category: category,
          clientId: clientId,
          documentIds: documentIds,
        );
    await loadCases();
  }

  Future<void> updateStatus(String caseId, CaseStatus status) async {
    await ref.read(caseServiceProvider).updateCaseStatus(caseId, status);
    await loadCases();
  }
}

final caseListProvider = StateNotifierProvider<CaseListNotifier, List<Case>>((ref) {
  return CaseListNotifier(ref);
});
