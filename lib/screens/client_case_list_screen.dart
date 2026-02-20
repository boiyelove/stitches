import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/bottom_navigation.dart';
import '../features/cases/case_service.dart';
import '../features/auth/auth_service.dart';
import '../features/filter/filter_service.dart';
import '../models/case.dart';

class ClientCaseListScreen extends ConsumerStatefulWidget {
  const ClientCaseListScreen({super.key});

  @override
  ConsumerState<ClientCaseListScreen> createState() => _ClientCaseListScreenState();
}

class _ClientCaseListScreenState extends ConsumerState<ClientCaseListScreen> {
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['Active', 'Pending', 'Closed'];

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(caseListProvider.notifier).loadCases());
  }

  @override
  Widget build(BuildContext context) {
    final allCases = ref.watch(filteredAndSortedCasesProvider);
    final user = ref.watch(authStateProvider);
    
    final myCases = user != null
        ? allCases.where((c) => c.clientId == user.id).toList()
        : <Case>[];

    final filteredCases = _filterCases(myCases);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text('My Cases'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => Navigator.pushNamed(context, '/filter'),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: _tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final tab = entry.value;
                final isSelected = index == _selectedTabIndex;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF137FEC) : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        tab,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : const Color(0xFF374151),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filteredCases.isEmpty
                ? const Center(child: Text('No cases found'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredCases.length,
                    itemBuilder: (context, index) {
                      final caseItem = filteredCases[index];
                      return _buildCaseCard(caseItem);
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 1),
    );
  }

  List<Case> _filterCases(List<Case> cases) {
    return switch (_selectedTabIndex) {
      0 => cases.where((c) => c.status == CaseStatus.active || c.status == CaseStatus.inProgress).toList(),
      1 => cases.where((c) => c.status == CaseStatus.pending).toList(),
      2 => cases.where((c) => c.status == CaseStatus.closed || c.status == CaseStatus.resolved).toList(),
      _ => cases,
    };
  }

  Widget _buildCaseCard(Case caseItem) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: _getStatusColor(caseItem.status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.gavel, color: _getStatusColor(caseItem.status)),
        ),
        title: Text(caseItem.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(_getCategoryName(caseItem.category)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getStatusColor(caseItem.status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _getStatusName(caseItem.status),
            style: TextStyle(
              fontSize: 12,
              color: _getStatusColor(caseItem.status),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        onTap: () => Navigator.pushNamed(context, '/case-tracking'),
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
}
