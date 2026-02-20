class Bid {
  final String id;
  final String auctionId;
  final String bidderId;
  final String? bidderName;
  final double amount;
  final DateTime createdAt;

  Bid({
    required this.id,
    required this.auctionId,
    required this.bidderId,
    this.bidderName,
    required this.amount,
    required this.createdAt,
  });

  factory Bid.fromJson(Map<String, dynamic> json) {
    return Bid(
      id: json['id'] as String,
      auctionId: json['auctionId'] as String,
      bidderId: json['bidderId'] as String,
      bidderName: json['bidderName'] as String?,
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'auctionId': auctionId,
      'bidderId': bidderId,
      'bidderName': bidderName,
      'amount': amount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
