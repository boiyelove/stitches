import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/watchlist_provider.dart';
import '../providers/auction_provider.dart';
import '../widgets/countdown_timer.dart';
import '../widgets/empty_state.dart';
import '../utils/app_colors.dart';

class WatchlistScreen extends ConsumerWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watchlistState = ref.watch(watchlistNotifierProvider);
    final auctions = ref.watch(auctionNotifierProvider).auctions;
    final watchlistAuctions = auctions.where((a) => watchlistState.isInWatchlist(a.id)).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Watchlist', style: TextStyle(color: AppColors.textDark)),
        centerTitle: true,
      ),
      body: watchlistAuctions.isEmpty
          ? EmptyState(
              icon: Icons.bookmark_border,
              title: 'No Items in Watchlist',
              message: 'Add items to your watchlist to track them and get notified about updates.',
              actionLabel: 'Browse Auctions',
              onAction: () => Navigator.pushReplacementNamed(context, '/home'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: watchlistAuctions.length,
              itemBuilder: (context, index) {
                final auction = watchlistAuctions[index];
                return GestureDetector(
                  onTap: () {
                    ref.read(auctionNotifierProvider.notifier).setSelectedAuction(auction);
                    Navigator.pushNamed(context, '/auction-detail');
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.surface),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: auction.images.first.url,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              width: 80,
                              height: 80,
                              color: AppColors.surface,
                              child: const Center(child: CircularProgressIndicator()),
                            ),
                            errorWidget: (context, url, error) => Container(
                              width: 80,
                              height: 80,
                              color: AppColors.surface,
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                auction.title,
                                style: const TextStyle(
                                  color: AppColors.textDark,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Current Bid: \$${auction.currentBid.toStringAsFixed(0)}',
                                style: const TextStyle(color: AppColors.secondary, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              CountdownTimer(
                                endTime: auction.endTime,
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.bookmark, color: AppColors.primary),
                          onPressed: () {
                            ref.read(watchlistNotifierProvider.notifier).removeFromWatchlist(auction.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Removed from watchlist')),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
