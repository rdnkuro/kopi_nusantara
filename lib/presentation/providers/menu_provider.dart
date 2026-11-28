import 'package:flutter/foundation.dart';

import '../../domain/entities/coffee_item.dart';
import '../../domain/usecases/get_coffee_menu.dart';

/// State management (Provider/ChangeNotifier) untuk halaman utama.
class MenuProvider extends ChangeNotifier {
  MenuProvider(GetCoffeeMenu getCoffeeMenu) : _allItems = getCoffeeMenu();

  final List<CoffeeItem> _allItems;
  final Set<String> _favoriteIds = {};

  String _query = '';
  CoffeeCategory _category = CoffeeCategory.all;
  bool _onlyFavorites = false;
  int _cartCount = 0;

  String get query => _query;
  CoffeeCategory get category => _category;
  bool get onlyFavorites => _onlyFavorites;
  int get cartCount => _cartCount;
  int get favoriteCount => _favoriteIds.length;

  bool isFavorite(String id) => _favoriteIds.contains(id);

  /// Daftar menu setelah dikenai pencarian, kategori, dan filter favorit.
  List<CoffeeItem> get items {
    final q = _query.trim().toLowerCase();
    return _allItems.where((item) {
      final matchCategory =
          _category == CoffeeCategory.all || item.category == _category;
      final matchQuery = q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q);
      final matchFavorite = !_onlyFavorites || _favoriteIds.contains(item.id);
      return matchCategory && matchQuery && matchFavorite;
    }).toList(growable: false);
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(CoffeeCategory value) {
    _category = value;
    notifyListeners();
  }

  void toggleOnlyFavorites() {
    _onlyFavorites = !_onlyFavorites;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (!_favoriteIds.add(id)) _favoriteIds.remove(id);
    notifyListeners();
  }

  void addToCart() {
    _cartCount++;
    notifyListeners();
  }
}
