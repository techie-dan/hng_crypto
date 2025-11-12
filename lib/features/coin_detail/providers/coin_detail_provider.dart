import 'package:flutter/foundation.dart';
import 'package:hng_crypto/data/models/coin_detail_model.dart';
import 'package:hng_crypto/data/repositories/coin_repository.dart';

enum DetailState { initial, loading, loaded, error }

class CoinDetailProvider extends ChangeNotifier {
  final CoinRepository _repository;
  
  CoinDetailModel? _coinDetail;
  List<ChartData> _chartData = [];
  DetailState _state = DetailState.initial;
  DetailState _chartState = DetailState.initial;
  String _errorMessage = '';
  String _chartErrorMessage = '';
  int _selectedDays = 7;

  CoinDetailProvider({CoinRepository? repository})
      : _repository = repository ?? CoinRepository();

  // Getters
  CoinDetailModel? get coinDetail => _coinDetail;
  List<ChartData> get chartData => _chartData;
  DetailState get state => _state;
  DetailState get chartState => _chartState;
  String get errorMessage => _errorMessage;
  String get chartErrorMessage => _chartErrorMessage;
  int get selectedDays => _selectedDays;
  bool get isLoading => _state == DetailState.loading;
  bool get hasError => _state == DetailState.error;
  bool get isChartLoading => _chartState == DetailState.loading;

  // Fetch coin detail
  Future<void> fetchCoinDetail(String coinId) async {
    _state = DetailState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _coinDetail = await _repository.getCoinDetail(coinId);
      _state = DetailState.loaded;
      
      // Also fetch chart data
      await fetchChartData(coinId, _selectedDays);
    } catch (e) {
      _state = DetailState.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  // Fetch chart data
  Future<void> fetchChartData(String coinId, int days) async {
    _chartState = DetailState.loading;
    _chartErrorMessage = '';
    _selectedDays = days;
    notifyListeners();

    try {
      _chartData = await _repository.getCoinChart(coinId, days);
      _chartState = DetailState.loaded;
    } catch (e) {
      _chartState = DetailState.error;
      _chartErrorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  // Change chart timeframe
  Future<void> changeTimeframe(String coinId, int days) async {
    if (_selectedDays != days) {
      await fetchChartData(coinId, days);
    }
  }

  // Reset state
  void reset() {
    _coinDetail = null;
    _chartData = [];
    _state = DetailState.initial;
    _chartState = DetailState.initial;
    _errorMessage = '';
    _chartErrorMessage = '';
    _selectedDays = 7;
    notifyListeners();
  }

  @override
  void dispose() {
    _repository.dispose();
    super.dispose();
  }
}