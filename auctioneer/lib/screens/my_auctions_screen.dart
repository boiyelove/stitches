import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/countdown_timer.dart';
import '../providers/auction_provider.dart';
import '../providers/bid_provider.dart';
import '../models/auction.dart';
import '../utils/app_colors.dart';

class MyAuctionsScreen extends ConsumerStatefulWidget {
  const MyAuctionsScreen({super.key});

  @override
  ConsumerState<MyAuctionsScreen> createState() => _MyAuctionsScreenState();
}

class _MyAuctionsScreenState extends ConsumerState<MyAuctionsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Auction> _getMyAuctions() {
    return ref.watch(auctionNotifierProvider).auctions.where((a) => a.sellerId == 'current_user').toList();
  }

  List<Auction> _getMyBids() {
    final bids = ref.watch(bidNotifierProvider).bids;
    final auctions = ref.watch(auctionNotifierProvider).auctions;
    final myBidAuctionIds = bids.where((b) => b.bidderId == 'current_user').map((b) => b.auctionId).toSet();
    return auctions.where((a) => myBidAuctionIds.contains(a.id)).toList();
  }

  bool _isWinning(String auctionId) {
    final bids = ref.watch(bidNotifierProvider).bids.where((b) => b.auctionId == auctionId).toList();
    if (bids.isEmpty) return false;
    bids.sort((a, b) => b.amount.compareTo(a.amount));
    return bids.first.bidderId == 'current_user';
  }

  @override
  Widget build(BuildContext context) {
    final myAuctions = _getMyAuctions();
    final myBids = _getMyBids();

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
                  const Expanded(
                    child: Text(
                      'My Auctions',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: TabBar(
                controller: _tabController,
                indicatorColor: AppColors.primary,
                indicatorWeight: 3,
                labelColor: AppColors.textDark,
                unselectedLabelColor: AppColors.secondary,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                tabs: const [
                  Tab(text: 'My Bids'),
                  Tab(text: 'My Auctions'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBidsList(myBids),
                  _buildAuctionsList(myAuctions),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 3),
    );
  }

  Widget _buildBidsList(List<Auction> auctions) {
    if (auctions.isEmpty) {
      return const Center(
        child: Text('No bids yet', style: TextStyle(color: AppColors.secondary, fontSize: 16)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: auctions.length,
      itemBuilder: (context, index) {
        final auction = auctions[index];
        final isWinning = _isWinning(auction.id);
        return _buildAuctionCard(auction, isWinning: isWinning);
      },
    );
  }

  Widget _buildAuctionsList(List<Auction> auctions) {
    if (auctions.isEmpty) {
      return const Center(
        child: Text('No auctions listed', style: TextStyle(color: AppColors.secondary, fontSize: 16)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: auctions.length,
      itemBuilder: (context, index) => _buildAuctionCard(auctions[index], showEdit: true),
    );
  }

  Widget _buildAuctionCard(Auction auction, {bool isWinning = false, bool showEdit = false}) {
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
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          auction.title,
                          style: const TextStyle(
                            color: AppColors.textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isWinning)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Winning',
                            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      if (showEdit)
                        IconButton(
                          icon: const Icon(Icons.edit, size: 20, color: AppColors.secondary),
                          onPressed: () {
                            ref.read(auctionNotifierProvider.notifier).setSelectedAuction(auction);
                            Navigator.pushNamed(context, '/edit-auction');
                          },
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Current Bid: \$${auction.currentBid.toStringAsFixed(0)}',
                    style: const TextStyle(color: AppColors.secondary, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  CountdownTimer(
                    endTime: auction.endTime,
                    style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${auction.bidCount} bids',
                    style: const TextStyle(color: AppColors.secondary, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
