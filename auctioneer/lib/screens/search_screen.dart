import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/countdown_timer.dart';
import '../providers/auction_provider.dart';
import '../providers/search_provider.dart';
import '../models/auction.dart';
import '../utils/app_colors.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;
  List<String> _searchHistory = [];

  @override
  void initState() {
    super.initState();
    _loadSearchHistory();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _searchHistory = prefs.getStringList('search_history') ?? [];
    });
  }

  Future<void> _saveSearchHistory(String query) async {
    if (query.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    _searchHistory.remove(query);
    _searchHistory.insert(0, query);
    if (_searchHistory.length > 10) {
      _searchHistory = _searchHistory.sublist(0, 10);
    }
    await prefs.setStringList('search_history', _searchHistory);
    setState(() {});
  }

  Future<void> _clearSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('search_history');
    setState(() => _searchHistory = []);
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _performSearch(query);
    });
  }

  void _performSearch(String query) {
    ref.read(searchNotifierProvider.notifier).setSearchQuery(query);
    if (query.isEmpty) {
      ref.read(searchNotifierProvider.notifier).setSearchResults([]);
      return;
    }

    ref.read(searchNotifierProvider.notifier).setSearching(true);
    final auctions = ref.read(auctionNotifierProvider).auctions;
    final results = auctions
        .where((a) =>
            a.title.toLowerCase().contains(query.toLowerCase()) ||
            a.description.toLowerCase().contains(query.toLowerCase()))
        .toList();
    ref.read(searchNotifierProvider.notifier).setSearchResults(results);
    ref.read(searchNotifierProvider.notifier).setSearching(false);
    _saveSearchHistory(query);
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: _onSearchChanged,
                        decoration: InputDecoration(
                          hintText: 'Search for items...',
                          hintStyle: const TextStyle(color: AppColors.secondary),
                          prefixIcon: const Icon(Icons.search, color: AppColors.secondary),
                          suffixIcon: searchState.searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, color: AppColors.secondary),
                                  onPressed: () {
                                    _searchController.clear();
                                    ref.read(searchNotifierProvider.notifier).clearSearch();
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (searchState.searchQuery.isEmpty && _searchHistory.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recent Searches',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    TextButton(
                      onPressed: _clearSearchHistory,
                      child: const Text('Clear All'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _searchHistory.length,
                  itemBuilder: (context, index) {
                    final query = _searchHistory[index];
                    return ListTile(
                      leading: const Icon(Icons.history, color: AppColors.secondary),
                      title: Text(query),
                      onTap: () {
                        _searchController.text = query;
                        _performSearch(query);
                      },
                      trailing: IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () async {
                          setState(() => _searchHistory.removeAt(index));
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setStringList('search_history', _searchHistory);
                        },
                      ),
                    );
                  },
                ),
              ),
            ] else if (searchState.isSearching)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (searchState.searchQuery.isNotEmpty && searchState.searchResults.isEmpty)
              const Expanded(
                child: Center(
                  child: Text('No results found', style: TextStyle(color: AppColors.secondary, fontSize: 16)),
                ),
              )
            else if (searchState.searchResults.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: searchState.searchResults.length,
                  itemBuilder: (context, index) => _buildAuctionCard(searchState.searchResults[index]),
                ),
              )
            else
              const Expanded(
                child: Center(
                  child: Text(
                    'Search for auctions',
                    style: TextStyle(color: AppColors.secondary, fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 1),
    );
  }

  Widget _buildAuctionCard(Auction auction) {
    return GestureDetector(
      onTap: () {
        ref.read(auctionNotifierProvider.notifier).setSelectedAuction(auction);
        Navigator.pushNamed(context, '/auction-detail');
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    auction.category.name,
                    style: const TextStyle(color: AppColors.secondary, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    auction.title,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Current Bid: \$${auction.currentBid.toStringAsFixed(0)}',
                    style: const TextStyle(color: AppColors.secondary, fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: CountdownTimer(
                      endTime: auction.endTime,
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.surface,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: auction.images.first.url,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(color: AppColors.secondary),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.image_not_supported,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
