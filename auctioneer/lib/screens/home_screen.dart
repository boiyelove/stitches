import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/countdown_timer.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_display.dart';
import '../providers/auction_provider.dart';
import '../providers/filter_provider.dart';
import '../providers/notification_provider.dart';
import '../utils/mock_data.dart';
import '../utils/app_colors.dart';
import '../models/auction.dart';
import '../services/api_service.dart';
import '../services/auction_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => _loadAuctions());
  }

  Future<void> _loadAuctions() async {
    ref.read(auctionNotifierProvider.notifier).setLoading(true);
    try {
      final auctionService = AuctionService(ApiService());
      final auctions = await auctionService.getAuctions();
      ref.read(auctionNotifierProvider.notifier).setAuctions(auctions);
      ref.read(auctionNotifierProvider.notifier).setError(null);
    } catch (e) {
      ref.read(auctionNotifierProvider.notifier).setError(e.toString());
      // Fallback to mock data if API fails
      ref.read(auctionNotifierProvider.notifier).setAuctions(MockData.generateAuctions());
    } finally {
      ref.read(auctionNotifierProvider.notifier).setLoading(false);
    }
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filters & Sort',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
                  ),
                  TextButton(
                    onPressed: () {
                      ref.read(filterNotifierProvider.notifier).clearFilters();
                      Navigator.pop(context);
                    },
                    child: const Text('Clear All'),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sort By',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 12),
                    _buildSortOption('Ending Soon', 'endingSoon'),
                    _buildSortOption('Newly Listed', 'newlyListed'),
                    _buildSortOption('Price: Low to High', 'priceLowToHigh'),
                    _buildSortOption('Price: High to Low', 'priceHighToLow'),
                    _buildSortOption('Most Bids', 'mostBids'),
                    const SizedBox(height: 24),
                    const Text(
                      'Price Range',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Min Price',
                              filled: true,
                              fillColor: AppColors.surface,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onChanged: (value) {
                              final min = double.tryParse(value);
                              final filterState = ref.read(filterNotifierProvider);
                              ref.read(filterNotifierProvider.notifier).setPriceRange(min, filterState.maxPrice);
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Max Price',
                              filled: true,
                              fillColor: AppColors.surface,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onChanged: (value) {
                              final max = double.tryParse(value);
                              final filterState = ref.read(filterNotifierProvider);
                              ref.read(filterNotifierProvider.notifier).setPriceRange(filterState.minPrice, max);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Condition',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 12),
                    _buildConditionOption('New'),
                    _buildConditionOption('Like New'),
                    _buildConditionOption('Used'),
                    const SizedBox(height: 24),
                    const Text(
                      'Location',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Enter location',
                        filled: true,
                        fillColor: AppColors.surface,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onChanged: (value) {
                        ref.read(filterNotifierProvider.notifier).setLocation(value.isEmpty ? null : value);
                      },
                    ),
                    const SizedBox(height: 24),
                    CheckboxListTile(
                      title: const Text('Free Shipping Only'),
                      value: ref.watch(filterNotifierProvider).freeShipping ?? false,
                      onChanged: (value) {
                        ref.read(filterNotifierProvider.notifier).setFreeShipping(value);
                      },
                      activeColor: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text(
                    'Apply Filters',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String label, String value) {
    final filterState = ref.watch(filterNotifierProvider);
    final isSelected = filterState.sortBy == value;
    return ListTile(
      title: Text(label),
      leading: Icon(
        isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        color: isSelected ? AppColors.primary : AppColors.secondary,
      ),
      selected: isSelected,
      onTap: () {
        ref.read(filterNotifierProvider.notifier).setSortBy(value);
      },
    );
  }

  Widget _buildConditionOption(String condition) {
    final filterState = ref.watch(filterNotifierProvider);
    final isSelected = filterState.condition == condition;
    return ListTile(
      title: Text(condition),
      leading: Icon(
        isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        color: isSelected ? AppColors.primary : AppColors.secondary,
      ),
      selected: isSelected,
      onTap: () {
        ref.read(filterNotifierProvider.notifier).setCondition(isSelected ? null : condition);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final auctionState = ref.watch(auctionNotifierProvider);
    final filterState = ref.watch(filterNotifierProvider);
    final filteredAuctions = ref.watch(filteredAuctionsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.menu, color: AppColors.textDark),
                  const Expanded(
                    child: Text(
                      'Live Auctions',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pushNamed(context, '/notifications'),
                        icon: const Icon(Icons.notifications_outlined, color: AppColors.textDark),
                      ),
                      Consumer(
                        builder: (context, ref, child) {
                          final notificationState = ref.watch(notificationNotifierProvider);
                          if (notificationState.unreadCount == 0) return const SizedBox.shrink();
                          return Positioned(
                            right: 8,
                            top: 8,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '${notificationState.unreadCount}',
                                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.pushNamed(context, '/watchlist'),
                    icon: const Icon(Icons.bookmark_border, color: AppColors.textDark),
                  ),
                  Stack(
                    children: [
                      IconButton(
                        onPressed: _showFilterSheet,
                        icon: const Icon(Icons.tune, color: AppColors.textDark),
                      ),
                      if (filterState.filterCount > 0)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${filterState.filterCount}',
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/search'),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const TextField(
                    enabled: false,
                    decoration: InputDecoration(
                      hintText: 'Search for items',
                      hintStyle: TextStyle(color: AppColors.secondary),
                      prefixIcon: Icon(Icons.search, color: AppColors.secondary),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: MockData.categories.map((category) {
                    final isSelected = filterState.selectedCategory?.id == category.id;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _buildCategoryChip(category.name, isSelected, () {
                        ref.read(filterNotifierProvider.notifier).setCategory(category);
                      }),
                    );
                  }).toList(),
                ),
              ),
            ),
            Expanded(
              child: auctionState.isLoading
                  ? ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: 5,
                      itemBuilder: (context, index) => const AuctionCardSkeleton(),
                    )
                  : auctionState.error != null
                      ? ErrorDisplay(
                          message: auctionState.error!,
                          onRetry: _loadAuctions,
                        )
                      : filteredAuctions.isEmpty
                          ? EmptyState(
                              icon: Icons.gavel,
                              title: 'No Auctions Found',
                              message: 'Try adjusting your filters or check back later for new auctions.',
                              actionLabel: 'Clear Filters',
                              onAction: () => ref.read(filterNotifierProvider.notifier).clearFilters(),
                            )
                          : RefreshIndicator(
                              onRefresh: _loadAuctions,
                              child: ListView.builder(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                itemCount: filteredAuctions.length,
                                itemBuilder: (context, index) => _buildAuctionItem(filteredAuctions[index]),
                              ),
                            ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.bottomRight,
                child: FloatingActionButton.extended(
                  onPressed: () => Navigator.pushNamed(context, '/list-item'),
                  backgroundColor: AppColors.primary,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    'List Item',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 0),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textDark,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildAuctionItem(Auction auction) {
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
