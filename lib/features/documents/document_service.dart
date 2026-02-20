import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';

class DocumentModel {
  final String id;
  final String name;
  final String path;
  final int size;
  final DateTime uploadedAt;

  const DocumentModel({
    required this.id,
    required this.name,
    required this.path,
    required this.size,
    required this.uploadedAt,
  });
}

class DocumentService {
  final Map<String, List<DocumentModel>> _documentsByCaseId = {};

  List<DocumentModel> getDocuments(String caseId) {
    return _documentsByCaseId[caseId] ?? [];
  }

  Future<List<DocumentModel>> uploadDocuments(String caseId, List<PlatformFile> files) async {
    await Future.delayed(const Duration(seconds: 1));

    final documents = files.map((file) {
      return DocumentModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: file.name,
        path: file.path ?? '',
        size: file.size,
        uploadedAt: DateTime.now(),
      );
    }).toList();

    if (!_documentsByCaseId.containsKey(caseId)) {
      _documentsByCaseId[caseId] = [];
    }

    _documentsByCaseId[caseId]!.addAll(documents);
    return documents;
  }

  Future<void> deleteDocument(String caseId, String documentId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final documents = _documentsByCaseId[caseId];
    if (documents != null) {
      documents.removeWhere((d) => d.id == documentId);
    }
  }
}

final documentServiceProvider = Provider<DocumentService>((ref) {
  return DocumentService();
});

class DocumentListNotifier extends StateNotifier<List<DocumentModel>> {
  DocumentListNotifier(this.ref, this.caseId) : super([]) {
    loadDocuments();
  }

  final Ref ref;
  final String caseId;

  Future<void> loadDocuments() async {
    state = ref.read(documentServiceProvider).getDocuments(caseId);
  }

  Future<void> uploadDocuments(List<PlatformFile> files) async {
    await ref.read(documentServiceProvider).uploadDocuments(caseId, files);
    await loadDocuments();
  }

  Future<void> deleteDocument(String documentId) async {
    await ref.read(documentServiceProvider).deleteDocument(caseId, documentId);
    await loadDocuments();
  }
}

final documentListProvider = StateNotifierProvider.family<DocumentListNotifier, List<DocumentModel>, String>(
  (ref, caseId) {
    return DocumentListNotifier(ref, caseId);
  },
);
