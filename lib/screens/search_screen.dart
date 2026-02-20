import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/search/search_service.dart';
import '../models/case.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filteredCases = ref.watch(filteredCasesProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search cases...',
            border: InputBorder.none,
          ),
          onChanged: (value) {
            ref.read(searchQueryProvider.notifier).updateQuery(value);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              ref.read(searchQueryProvider.notifier).clear();
            },
          ),
        ],
      ),
      body: filteredCases.isEmpty
          ? const Center(child: Text('No cases found'))
          : ListView.builder(
              itemCount: filteredCases.length,
              itemBuilder: (context, index) {
                final caseItem = filteredCases[index];
                return ListTile(
                  leading: const Icon(Icons.gavel),
                  title: Text(caseItem.title),
                  subtitle: Text(_getCategoryName(caseItem.category)),
                  trailing: _buildStatusBadge(caseItem.status),
                  onTap: () => Navigator.pushNamed(context, '/case-tracking'),
                );
              },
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

  Widget _buildStatusBadge(CaseStatus status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        _getStatusName(status),
        style: TextStyle(
          fontSize: 12,
          color: _getStatusColor(status),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _getStatusName(CaseStatus status) {
    return switch (status) {
      CaseStatus.pending => 'Pending',
      CaseStatus.active => 'Active',
      CaseStatus.inProgress => 'In Progress',
      CaseStatus.resolved => 'Resolved',
      CaseStatus.closed => 'Closed',
    };
  }

  Color _getStatusColor(CaseStatus status) {
    return switch (status) {
      CaseStatus.pending => Colors.orange,
      CaseStatus.active => Colors.blue,
      CaseStatus.inProgress => Colors.purple,
      CaseStatus.resolved => Colors.green,
      CaseStatus.closed => Colors.grey,
    };
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
