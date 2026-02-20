import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../features/documents/document_service.dart';

class DocumentUploadScreen extends ConsumerWidget {
  const DocumentUploadScreen({super.key, required this.caseId});

  final String caseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documents = ref.watch(documentListProvider(caseId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Documents'),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file),
            onPressed: () => _uploadDocuments(context, ref),
          ),
        ],
      ),
      body: documents.isEmpty
          ? const Center(child: Text('No documents uploaded'))
          : ListView.builder(
              itemCount: documents.length,
              itemBuilder: (context, index) {
                final doc = documents[index];
                return ListTile(
                  leading: const Icon(Icons.insert_drive_file),
                  title: Text(doc.name),
                  subtitle: Text('${(doc.size / 1024).toStringAsFixed(1)} KB'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      ref.read(documentListProvider(caseId).notifier).deleteDocument(doc.id);
                    },
                  ),
                );
              },
            ),
    );
  }

  Future<void> _uploadDocuments(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result != null) {
      await ref.read(documentListProvider(caseId).notifier).uploadDocuments(result.files);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Documents uploaded')),
        );
      }
    }
  }
}
