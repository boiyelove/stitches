import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/countdown_timer.dart';
import '../providers/auction_provider.dart';
import '../providers/bid_provider.dart';
import '../providers/watchlist_provider.dart';
import '../models/bid.dart';
import '../utils/app_colors.dart';

class AuctionDetailScreen extends ConsumerStatefulWidget {
  const AuctionDetailScreen({super.key});

  @override
  ConsumerState<AuctionDetailScreen> createState() => _AuctionDetailScreenState();
}

class _AuctionDetailScreenState extends ConsumerState<AuctionDetailScreen> {
  final _bidController = TextEditingController();
  final _pageController = PageController();

  @override
  void dispose() {
    _bidController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _placeBid() async {
    final auction = ref.read(auctionNotifierProvider).selectedAuction;
    if (auction == null) return;

    final bidAmount = double.tryParse(_bidController.text);
    if (bidAmount == null) {
      _showError('Please enter a valid amount');
      return;
    }

    final minBid = auction.currentBid + 100;
    if (bidAmount < minBid) {
      _showError('Minimum bid is \$${minBid.toStringAsFixed(0)}');
      return;
    }

    final confirmed = await _showConfirmDialog(bidAmount);
    if (confirmed != true) return;

    ref.read(bidNotifierProvider.notifier).setLoading(true);
    await Future.delayed(const Duration(seconds: 1));

    final bid = Bid(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      auctionId: auction.id,
      bidderId: 'current_user',
      bidderName: 'You',
      amount: bidAmount,
      createdAt: DateTime.now(),
    );

    ref.read(bidNotifierProvider.notifier).addBid(bid);
    
    final updatedAuction = auction;
    ref.read(auctionNotifierProvider.notifier).updateAuction(updatedAuction);
    ref.read(bidNotifierProvider.notifier).setLoading(false);

    if (mounted) {
      _bidController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bid placed successfully!')),
      );
    }
  }

  Future<bool?> _showConfirmDialog(double amount) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Bid'),
        content: Text('Are you sure you want to place a bid of \$${amount.toStringAsFixed(0)}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auction = ref.watch(auctionNotifierProvider).selectedAuction;
    final bidState = ref.watch(bidNotifierProvider);

    if (auction == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Auction Detail')),
        body: const Center(child: Text('No auction selected')),
      );
    }

    final bids = bidState.bids.where((b) => b.auctionId == auction.id).toList();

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
                    child: Text(
                      auction.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final watchlistState = ref.watch(watchlistNotifierProvider);
                      final isInWatchlist = watchlistState.isInWatchlist(auction.id);
                      return IconButton(
                        onPressed: () {
                          ref.read(watchlistNotifierProvider.notifier).toggleWatchlist(auction.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(isInWatchlist ? 'Removed from watchlist' : 'Added to watchlist'),
                            ),
                          );
                        },
                        icon: Icon(
                          isInWatchlist ? Icons.bookmark : Icons.bookmark_border,
                          color: AppColors.primary,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 200,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: auction.images.length,
                        itemBuilder: (context, index) => _buildImageCard(auction.images[index].url),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            auction.title,
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            auction.description,
                            style: const TextStyle(color: AppColors.textDark, fontSize: 16),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Current Bid',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$${auction.currentBid.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Highest Bidder: ${auction.sellerName}',
                            style: const TextStyle(color: AppColors.secondary, fontSize: 14),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Time Remaining',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 16),
                          CountdownTimer(
                            endTime: auction.endTime,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Starting Bid',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$${auction.startingBid.toStringAsFixed(0)}',
                            style: const TextStyle(color: AppColors.textDark, fontSize: 16),
                          ),
                          const SizedBox(height: 24),
                          TextField(
                            controller: _bidController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: 'Your Bid (Min. \$${(auction.currentBid + 100).toStringAsFixed(0)})',
                              hintStyle: const TextStyle(color: AppColors.secondary),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: AppColors.border),
                              ),
                              filled: true,
                              fillColor: AppColors.background,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: bidState.isLoading || auction.timeRemaining.isNegative ? null : _placeBid,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: bidState.isLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                    )
                                  : Text(
                                      auction.timeRemaining.isNegative ? 'Auction Ended' : 'Place Bid',
                                      style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                            ),
                          ),
                          if (auction.timeRemaining.isNegative) ...[
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => Navigator.pushNamed(context, '/payment'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                                child: const Text(
                                  'Proceed to Payment',
                                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          const Text(
                            'Bid History',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 16),
                          if (bids.isEmpty)
                            const Text('No bids yet', style: TextStyle(color: AppColors.secondary))
                          else
                            ...bids.map((bid) => _buildBidHistoryItem(
                                  bid.bidderName ?? 'Anonymous',
                                  '\$${bid.amount.toStringAsFixed(0)}',
                                  '${bid.createdAt.hour}:${bid.createdAt.minute.toString().padLeft(2, '0')}',
                                )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 0),
    );
  }

  Widget _buildImageCard(String imageUrl) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          placeholder: (context, url) => const Center(
            child: CircularProgressIndicator(color: AppColors.secondary),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.image_not_supported),
        ),
      ),
    );
  }

  Widget _buildBidHistoryItem(String bidder, String amount, String time) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bidder,
                style: const TextStyle(color: AppColors.textDark, fontSize: 16, fontWeight: FontWeight.w500),
              ),
              Text(amount, style: const TextStyle(color: AppColors.secondary, fontSize: 14)),
            ],
          ),
          Text(time, style: const TextStyle(color: AppColors.secondary, fontSize: 14)),
        ],
      ),
    );
  }
}
