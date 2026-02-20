import 'auction_image.dart';
import 'category.dart';

class Auction {
  final String id;
  final String title;
  final String description;
  final double startingBid;
  final double currentBid;
  final String sellerId;
  final String? sellerName;
  final Category category;
  final List<AuctionImage> images;
  final DateTime startTime;
  final DateTime endTime;
  final String status;
  final int bidCount;

  Auction({
    required this.id,
    required this.title,
    required this.description,
    required this.startingBid,
    required this.currentBid,
    required this.sellerId,
    this.sellerName,
    required this.category,
    required this.images,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.bidCount,
  });

  factory Auction.fromJson(Map<String, dynamic> json) {
    return Auction(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      startingBid: (json['startingBid'] as num).toDouble(),
      currentBid: (json['currentBid'] as num).toDouble(),
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String?,
      category: Category.fromJson(json['category'] as Map<String, dynamic>),
      images: (json['images'] as List)
          .map((img) => AuctionImage.fromJson(img as Map<String, dynamic>))
          .toList(),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      status: json['status'] as String,
      bidCount: json['bidCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'startingBid': startingBid,
      'currentBid': currentBid,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'category': category.toJson(),
      'images': images.map((img) => img.toJson()).toList(),
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'status': status,
      'bidCount': bidCount,
    };
  }

  Duration get timeRemaining => endTime.difference(DateTime.now());
  bool get isActive => status == 'active' && timeRemaining.inSeconds > 0;
}
