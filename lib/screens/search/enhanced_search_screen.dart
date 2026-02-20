import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/advanced_features_provider.dart';
import '../../services/search_service.dart';

class EnhancedSearchScreen extends ConsumerStatefulWidget {
  const EnhancedSearchScreen({super.key});

  @override
  ConsumerState<EnhancedSearchScreen> createState() => _EnhancedSearchScreenState();
}

class _EnhancedSearchScreenState extends ConsumerState<EnhancedSearchScreen> {
  final _searchController = TextEditingController();
  SearchCategory _category = SearchCategory.all;
  List<SearchResult> _results = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _performSearch() async {
    if (_searchController.text.isEmpty) {
      setState(() => _results = []);
      return;
    }

    setState(() => _isLoading = true);

    final service = ref.read(searchServiceProvider);
    final results = await service.search(
      _searchController.text,
      category: _category,
    );

    setState(() {
      _results = results;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _results = []);
                      },
                    ),
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _performSearch(),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: SearchCategory.values.map((cat) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat.name.toUpperCase()),
                          selected: _category == cat,
                          onSelected: (selected) {
                            setState(() => _category = cat);
                            _performSearch();
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty
                    ? const Center(child: Text('No results'))
                    : _buildResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    final grouped = <SearchCategory, List<SearchResult>>{};
    for (final result in _results) {
      grouped.putIfAbsent(result.category, () => []).add(result);
    }

    return ListView(
      children: grouped.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                entry.key.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ...entry.value.map((result) => ListTile(
                  leading: _getCategoryIcon(result.category),
                  title: Text(result.title),
                  subtitle: Text(result.subtitle),
                  onTap: () => _navigateToDetail(result),
                )),
            const Divider(),
          ],
        );
      }).toList(),
    );
  }

  Icon _getCategoryIcon(SearchCategory category) {
    switch (category) {
      case SearchCategory.assets:
        return const Icon(Icons.inventory_2);
      case SearchCategory.parts:
        return const Icon(Icons.build);
      case SearchCategory.tasks:
        return const Icon(Icons.task);
      case SearchCategory.repairs:
        return const Icon(Icons.handyman);
      case SearchCategory.all:
        return const Icon(Icons.search);
    }
  }

  void _navigateToDetail(SearchResult result) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Navigate to ${result.category.name}: ${result.title}')),
    );
  }
}
