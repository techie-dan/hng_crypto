class ApiConstants {
  // API Base URL
  static const String baseUrl = 'https://api.coingecko.com/api/v3';
  
  // Endpoints
  static const String coinsMarkets = '/coins/markets';
  static const String coinDetail = '/coins';
  static const String coinMarketChart = '/market_chart';
  
  // Query Parameters
  static const String vsCurrency = 'usd';
  static const String order = 'market_cap_desc';
  static const int perPage = 50;
  
  // Timeout
  static const Duration timeout = Duration(seconds: 30);
  
  // Build URLs
  static String getCoinsMarketsUrl({
    int page = 1,
    int perPageLimit = perPage,
  }) {
    return '$baseUrl$coinsMarkets?vs_currency=$vsCurrency&order=$order&per_page=$perPageLimit&page=$page&sparkline=false&price_change_percentage=24h';
  }
  
  static String getCoinDetailUrl(String coinId) {
    return '$baseUrl$coinDetail/$coinId?localization=false&tickers=false&community_data=false&developer_data=false';
  }
  
  static String getCoinChartUrl(String coinId, int days) {
    return '$baseUrl$coinDetail/$coinId$coinMarketChart?vs_currency=$vsCurrency&days=$days';
  }
}