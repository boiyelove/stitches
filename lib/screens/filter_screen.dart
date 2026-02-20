import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/filter/filter_service.dart';
import '../models/case.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(filterOptionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filter & Sort'),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(filterOptionsProvider.notifier).reset();
            },
            child: const Text('Reset'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...CaseStatus.values.map((status) {
            return CheckboxListTile(
              title: Text(_getStatusName(status)),
              value: options.statuses.contains(status),
              onChanged: (value) {
                final statuses = List<CaseStatus>.from(options.statuses);
                if (value == true) {
                  statuses.add(status);
                } else {
                  statuses.remove(status);
                }
                ref.read(filterOptionsProvider.notifier).updateStatuses(statuses);
              },
            );
          }),
          const Divider(),
          const Text('Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...LegalCategory.values.map((category) {
            return CheckboxListTile(
              title: Text(_getCategoryName(category)),
              value: options.categories.contains(category),
              onChanged: (value) {
                final categories = List<LegalCategory>.from(options.categories);
                if (value == true) {
                  categories.add(category);
                } else {
                  categories.remove(category);
                }
                ref.read(filterOptionsProvider.notifier).updateCategories(categories);
              },
            );
          }),
          const Divider(),
          const Text('Sort By', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...SortBy.values.map((sortBy) {
            return RadioListTile<SortBy>(
              title: Text(_getSortByName(sortBy)),
              value: sortBy,
              groupValue: options.sortBy,
              onChanged: (value) {
                if (value != null) {
                  ref.read(filterOptionsProvider.notifier).updateSortBy(value);
                }
              },
            );
          }),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Apply Filters'),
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

  String _getSortByName(SortBy sortBy) {
    return switch (sortBy) {
      SortBy.dateNewest => 'Date (Newest First)',
      SortBy.dateOldest => 'Date (Oldest First)',
      SortBy.titleAZ => 'Title (A-Z)',
      SortBy.titleZA => 'Title (Z-A)',
      SortBy.status => 'Status',
    };
  }
}
