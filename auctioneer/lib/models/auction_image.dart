class AuctionImage {
  final String id;
  final String url;
  final int order;

  AuctionImage({
    required this.id,
    required this.url,
    required this.order,
  });

  factory AuctionImage.fromJson(Map<String, dynamic> json) {
    return AuctionImage(
      id: json['id'] as String,
      url: json['url'] as String,
      order: json['order'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'url': url,
      'order': order,
    };
  }
}
