import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:hng_crypto/data/models/coin_model.dart';
import 'package:hng_crypto/data/models/coin_detail_model.dart';
import 'package:hng_crypto/core/constants/api_constants.dart';

class ApiService {
  final http.Client _client = http.Client();

  // Fetch coins list
  Future<List<CoinModel>> fetchCoins({int page = 1}) async {
    try {
      final url = ApiConstants.getCoinsMarketsUrl(page: page);
      
      final response = await _client
          .get(Uri.parse(url))
          .timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((coin) => CoinModel.fromJson(coin)).toList();
      } else if (response.statusCode == 429) {
        throw Exception('Rate limit exceeded. Please try again later.');
      } else {
        throw Exception('Failed to load coins: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No internet connection. Please check your network.');
    } on http.ClientException {
      throw Exception('Network error. Please try again.');
    } on FormatException {
      throw Exception('Invalid data format received.');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // Fetch coin details
  Future<CoinDetailModel> fetchCoinDetail(String coinId) async {
    try {
      final url = ApiConstants.getCoinDetailUrl(coinId);
      
      final response = await _client
          .get(Uri.parse(url))
          .timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return CoinDetailModel.fromJson(jsonData);
      } else if (response.statusCode == 429) {
        throw Exception('Rate limit exceeded. Please try again later.');
      } else {
        throw Exception('Failed to load coin details: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No internet connection. Please check your network.');
    } on http.ClientException {
      throw Exception('Network error. Please try again.');
    } on FormatException {
      throw Exception('Invalid data format received.');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // Fetch coin chart data
  Future<List<ChartData>> fetchCoinChart(String coinId, int days) async {
    try {
      final url = ApiConstants.getCoinChartUrl(coinId, days);
      
      final response = await _client
          .get(Uri.parse(url))
          .timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List<dynamic> prices = jsonData['prices'];
        return prices.map((price) => ChartData.fromJson(price)).toList();
      } else if (response.statusCode == 429) {
        throw Exception('Rate limit exceeded. Please try again later.');
      } else {
        throw Exception('Failed to load chart data: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No internet connection. Please check your network.');
    } on http.ClientException {
      throw Exception('Network error. Please try again.');
    } on FormatException {
      throw Exception('Invalid data format received.');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // Dispose
  void dispose() {
    _client.close();
  }
}