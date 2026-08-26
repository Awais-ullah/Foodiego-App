import 'package:flutter/foundation.dart';
import '../models/food_item.dart';

/// Holds the set of favorited food items and notifies listeners
/// whenever it changes, so any screen (FoodCard, Favorites screen,
/// Food Details) stays in sync automatically.
class FavoritesProvider extends ChangeNotifier {
  final List<FoodItem> _favorites = [];

  List<FoodItem> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(String foodId) {
    return _favorites.any((f) => f.id == foodId);
  }

  void toggleFavorite(FoodItem food) {
    if (isFavorite(food.id)) {
      _favorites.removeWhere((f) => f.id == food.id);
    } else {
      _favorites.add(food);
    }
    notifyListeners();
  }
}
