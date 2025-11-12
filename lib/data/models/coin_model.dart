class CoinModel {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final double currentPrice;
  final int marketCapRank;
  final double? priceChangePercentage24h;
  final double? marketCap;
  final double? high24h;
  final double? low24h;

  CoinModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.marketCapRank,
    this.priceChangePercentage24h,
    this.marketCap,
    this.high24h,
    this.low24h,
  });

  // From JSON
  factory CoinModel.fromJson(Map<String, dynamic> json) {
    return CoinModel(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      currentPrice: (json['current_price'] ?? 0).toDouble(),
      marketCapRank: json['market_cap_rank'] ?? 0,
      priceChangePercentage24h: json['price_change_percentage_24h']?.toDouble(),
      marketCap: json['market_cap']?.toDouble(),
      high24h: json['high_24h']?.toDouble(),
      low24h: json['low_24h']?.toDouble(),
    );
  }

  // To JSON (for storage)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'name': name,
      'image': image,
      'current_price': currentPrice,
      'market_cap_rank': marketCapRank,
      'price_change_percentage_24h': priceChangePercentage24h,
      'market_cap': marketCap,
      'high_24h': high24h,
      'low_24h': low24h,
    };
  }

  // Checks if price is up or down
  bool get isPriceUp => (priceChangePercentage24h ?? 0) >= 0;
}