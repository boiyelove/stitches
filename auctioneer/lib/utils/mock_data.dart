import '../models/auction.dart';
import '../models/auction_image.dart';
import '../models/category.dart';

class MockData {
  static final List<Category> categories = [
    Category(id: '1', name: 'All'),
    Category(id: '2', name: 'Electronics'),
    Category(id: '3', name: 'Collectibles'),
    Category(id: '4', name: 'Fashion'),
  ];

  static List<Auction> generateAuctions() {
    final now = DateTime.now();
    return [
      Auction(
        id: '1',
        title: 'Vintage Rolex Submariner',
        description: 'This vintage Rolex Submariner, a classic timepiece, is known for its durability and timeless design.',
        startingBid: 10000,
        currentBid: 12500,
        sellerId: 'seller1',
        sellerName: 'Watch Collector',
        category: categories[3],
        images: [
          AuctionImage(id: '1', url: 'https://picsum.photos/400/300?random=1', order: 0),
          AuctionImage(id: '2', url: 'https://picsum.photos/400/300?random=10', order: 1),
        ],
        startTime: now.subtract(const Duration(days: 2)),
        endTime: now.add(const Duration(hours: 2, minutes: 30)),
        status: 'active',
        bidCount: 15,
      ),
      Auction(
        id: '2',
        title: 'Signed Michael Jordan Jersey',
        description: 'Authentic signed Michael Jordan jersey from the 1996 championship season.',
        startingBid: 800,
        currentBid: 1200,
        sellerId: 'seller2',
        sellerName: 'Sports Memorabilia',
        category: categories[2],
        images: [
          AuctionImage(id: '3', url: 'https://picsum.photos/400/300?random=2', order: 0),
        ],
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now.add(const Duration(hours: 8)),
        status: 'active',
        bidCount: 8,
      ),
      Auction(
        id: '3',
        title: 'Limited Edition Sneakers',
        description: 'Rare Nike Air Jordan 1 Retro High OG in pristine condition.',
        startingBid: 200,
        currentBid: 350,
        sellerId: 'seller3',
        sellerName: 'Sneaker Head',
        category: categories[3],
        images: [
          AuctionImage(id: '4', url: 'https://picsum.photos/400/300?random=3', order: 0),
        ],
        startTime: now.subtract(const Duration(hours: 12)),
        endTime: now.add(const Duration(days: 1, hours: 12)),
        status: 'active',
        bidCount: 12,
      ),
      Auction(
        id: '4',
        title: 'Antique Coin Collection',
        description: 'Rare collection of ancient Roman coins from 100-300 AD.',
        startingBid: 300,
        currentBid: 500,
        sellerId: 'seller4',
        sellerName: 'Coin Collector',
        category: categories[2],
        images: [
          AuctionImage(id: '5', url: 'https://picsum.photos/400/300?random=4', order: 0),
        ],
        startTime: now.subtract(const Duration(hours: 6)),
        endTime: now.add(const Duration(hours: 4, minutes: 15)),
        status: 'active',
        bidCount: 6,
      ),
      Auction(
        id: '5',
        title: 'MacBook Pro M3 Max',
        description: 'Brand new sealed MacBook Pro 16-inch with M3 Max chip, 64GB RAM.',
        startingBid: 2500,
        currentBid: 3200,
        sellerId: 'seller5',
        sellerName: 'Tech Seller',
        category: categories[1],
        images: [
          AuctionImage(id: '6', url: 'https://picsum.photos/400/300?random=5', order: 0),
        ],
        startTime: now.subtract(const Duration(hours: 3)),
        endTime: now.add(const Duration(hours: 18)),
        status: 'active',
        bidCount: 20,
      ),
    ];
  }
}
