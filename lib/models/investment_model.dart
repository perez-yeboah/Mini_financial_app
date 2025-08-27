class Investment {
  final String name;
  final String symbol;
  final double price;
  final double change;
  final String imageUrl;

  Investment({
    required this.name,
    required this.symbol,
    required this.price,
    required this.change,
    required this.imageUrl,
  });

  factory Investment.fromJson(Map<String, dynamic> json) {
    return Investment(
      name: json['name'],
      symbol: json['symbol'].toUpperCase(),
      price: (json['current_price'] as num).toDouble(),
      change: (json['price_change_percentage_24h'] as num).toDouble(),
      imageUrl: json['image'] ?? "",
    );
  }
}
