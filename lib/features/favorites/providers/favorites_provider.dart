import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hng_crypto/data/models/coin_model.dart';

class FavoritesProvider extends ChangeNotifier {
  List<CoinModel> _favorites = [];
  static const String _favoritesKey = 'favorites_coins';

  List<CoinModel> get favorites => _favorites;

  // Initialize and load favorites from storage
  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? favoritesJson = prefs.getString(_favoritesKey);
      
      if (favoritesJson != null) {
        final List<dynamic> decoded = json.decode(favoritesJson);
        _favorites = decoded.map((coin) => CoinModel.fromJson(coin)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  // Save favorites to storage
  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encoded = json.encode(
        _favorites.map((coin) => coin.toJson()).toList(),
      );
      await prefs.setString(_favoritesKey, encoded);
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  // Check if coin is favorite
  bool isFavorite(String coinId) {
    return _favorites.any((coin) => coin.id == coinId);
  }

  // Toggle favorite
  Future<void> toggleFavorite(CoinModel coin) async {
    if (isFavorite(coin.id)) {
      _favorites.removeWhere((c) => c.id == coin.id);
    } else {
      _favorites.add(coin);
    }
    
    notifyListeners();
    await _saveFavorites();
  }

  // Clear all favorites
  Future<void> clearFavorites() async {
    _favorites.clear();
    notifyListeners();
    await _saveFavorites();
  }
}