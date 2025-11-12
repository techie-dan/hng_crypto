import 'package:hng_crypto/data/models/coin_model.dart';
import 'package:hng_crypto/data/models/coin_detail_model.dart';
import 'package:hng_crypto/data/services/api_service.dart';

class CoinRepository {
  final ApiService _apiService;

  CoinRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  // Get coins with error handling
  Future<List<CoinModel>> getCoins({int page = 1}) async {
    try {
      return await _apiService.fetchCoins(page: page);
    } catch (e) {
      rethrow;
    }
  }

  // Get coin detail
  Future<CoinDetailModel> getCoinDetail(String coinId) async {
    try {
      return await _apiService.fetchCoinDetail(coinId);
    } catch (e) {
      rethrow;
    }
  }

  // Get coin chart data
  Future<List<ChartData>> getCoinChart(String coinId, int days) async {
    try {
      return await _apiService.fetchCoinChart(coinId, days);
    } catch (e) {
      rethrow;
    }
  }

  // Dispose
  void dispose() {
    _apiService.dispose();
  }
}