import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/loading_widgets.dart';
import '../core/utils/error_handler.dart';
import '../models/case.dart';
import '../features/cases/case_service.dart';
import '../features/auth/auth_service.dart';

class SubmitCaseScreen extends ConsumerStatefulWidget {
  const SubmitCaseScreen({super.key});

  @override
  ConsumerState<SubmitCaseScreen> createState() => _SubmitCaseScreenState();
}

class _SubmitCaseScreenState extends ConsumerState<SubmitCaseScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  LegalCategory? _selectedCategory;
  List<PlatformFile> _uploadedFiles = [];
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isSubmitting,
      message: 'Submitting case...',
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('New Case'),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Case Title', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: 'e.g., Eviction Notice Dispute',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Description', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              TextField(
                controller: _descriptionController,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'Provide details...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Legal Category', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              DropdownButtonFormField<LegalCategory>(
                value: _selectedCategory,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                hint: const Text('Select category'),
                items: LegalCategory.values.map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(_getCategoryName(cat)));
                }).toList(),
                onChanged: (value) => setState(() => _selectedCategory = value),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _pickFiles,
                child: Text('Upload Documents (${_uploadedFiles.length})'),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
        bottomSheet: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: LoadingButton(
                  onPressed: _submitCase,
                  isLoading: _isSubmitting,
                  child: const Text('Submit Case'),
                ),
              ),
              const BottomNavigation(currentIndex: 1),
            ],
          ),
        ),
      ),
    );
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

  Future<void> _pickFiles() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result != null) setState(() => _uploadedFiles = result.files);
  }

  Future<void> _submitCase() async {
    if (_titleController.text.isEmpty || _selectedCategory == null) {
      ErrorHandler.showError(context, 'Please fill all required fields');
      return;
    }

    final user = ref.read(authStateProvider);
    if (user == null) {
      ErrorHandler.showError(context, 'Please login first');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await ref.read(caseListProvider.notifier).createCase(
            title: _titleController.text,
            description: _descriptionController.text,
            category: _selectedCategory!,
            clientId: user.id,
          );

      if (mounted) {
        ErrorHandler.showSuccess(context, 'Case submitted successfully!');
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ErrorHandler.showError(context, 'Failed to submit case');
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
