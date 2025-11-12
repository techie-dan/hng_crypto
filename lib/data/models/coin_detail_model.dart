class CoinDetailModel {
  final String id;
  final String symbol;
  final String name;
  final String description;
  final String image;
  final double currentPrice;
  final double? marketCap;
  final int? marketCapRank;
  final double? high24h;
  final double? low24h;
  final double? priceChange24h;
  final double? priceChangePercentage24h;
  final double? circulatingSupply;
  final double? totalSupply;

  CoinDetailModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.description,
    required this.image,
    required this.currentPrice,
    this.marketCap,
    this.marketCapRank,
    this.high24h,
    this.low24h,
    this.priceChange24h,
    this.priceChangePercentage24h,
    this.circulatingSupply,
    this.totalSupply,
  });

  factory CoinDetailModel.fromJson(Map<String, dynamic> json) {
    return CoinDetailModel(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      description: json['description']?['en'] ?? '',
      image: json['image']?['large'] ?? '',
      currentPrice: json['market_data']?['current_price']?['usd']?.toDouble() ?? 0.0,
      marketCap: json['market_data']?['market_cap']?['usd']?.toDouble(),
      marketCapRank: json['market_cap_rank'],
      high24h: json['market_data']?['high_24h']?['usd']?.toDouble(),
      low24h: json['market_data']?['low_24h']?['usd']?.toDouble(),
      priceChange24h: json['market_data']?['price_change_24h']?.toDouble(),
      priceChangePercentage24h: json['market_data']?['price_change_percentage_24h']?.toDouble(),
      circulatingSupply: json['market_data']?['circulating_supply']?.toDouble(),
      totalSupply: json['market_data']?['total_supply']?.toDouble(),
    );
  }

  bool get isPriceUp => (priceChangePercentage24h ?? 0) >= 0;
}

// Chart Data Model
class ChartData {
  final DateTime timestamp;
  final double price;

  ChartData({
    required this.timestamp,
    required this.price,
  });

  factory ChartData.fromJson(List<dynamic> json) {
    return ChartData(
      timestamp: DateTime.fromMillisecondsSinceEpoch(json[0]),
      price: (json[1] as num).toDouble(),
    );
  }
}