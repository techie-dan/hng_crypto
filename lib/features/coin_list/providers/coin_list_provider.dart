import 'package:flutter/foundation.dart';
import 'package:hng_crypto/data/models/coin_model.dart';
import 'package:hng_crypto/data/repositories/coin_repository.dart';

enum CoinListState { initial, loading, loaded, error }

class CoinListProvider extends ChangeNotifier {
  final CoinRepository _repository;
  
  List<CoinModel> _coins = [];
  List<CoinModel> _filteredCoins = [];
  CoinListState _state = CoinListState.initial;
  String _errorMessage = '';
  String _searchQuery = '';

  CoinListProvider({CoinRepository? repository})
      : _repository = repository ?? CoinRepository();

  // Getters
  List<CoinModel> get coins => _filteredCoins.isEmpty && _searchQuery.isEmpty 
      ? _coins 
      : _filteredCoins;
  CoinListState get state => _state;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get isLoading => _state == CoinListState.loading;
  bool get hasError => _state == CoinListState.error;
  bool get isEmpty => _coins.isEmpty && _state == CoinListState.loaded;

  // Fetch coins
  Future<void> fetchCoins() async {
    _state = CoinListState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _coins = await _repository.getCoins();
      _state = CoinListState.loaded;
      
      // Apply search if there's an active query
      if (_searchQuery.isNotEmpty) {
        _filterCoins(_searchQuery);
      }
    } catch (e) {
      _state = CoinListState.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  // Refresh coins
  Future<void> refreshCoins() async {
    await fetchCoins();
  }

  // Search coins
  void searchCoins(String query) {
    _searchQuery = query;
    _filterCoins(query);
    notifyListeners();
  }

  // Filter coins based on search query
  void _filterCoins(String query) {
    if (query.isEmpty) {
      _filteredCoins = [];
      return;
    }

    final lowercaseQuery = query.toLowerCase();
    _filteredCoins = _coins.where((coin) {
      return coin.name.toLowerCase().contains(lowercaseQuery) ||
             coin.symbol.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  // Clear search
  void clearSearch() {
    _searchQuery = '';
    _filteredCoins = [];
    notifyListeners();
  }

  @override
  void dispose() {
    _repository.dispose();
    super.dispose();
  }
}