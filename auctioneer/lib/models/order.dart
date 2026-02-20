class Order {
  final String id;
  final String auctionId;
  final String buyerId;
  final String sellerId;
  final double amount;
  final String status;
  final DateTime createdAt;
  final String? paymentId;

  Order({
    required this.id,
    required this.auctionId,
    required this.buyerId,
    required this.sellerId,
    required this.amount,
    required this.status,
    required this.createdAt,
    this.paymentId,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      auctionId: json['auctionId'] as String,
      buyerId: json['buyerId'] as String,
      sellerId: json['sellerId'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      paymentId: json['paymentId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'auctionId': auctionId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      'amount': amount,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'paymentId': paymentId,
    };
  }
}
