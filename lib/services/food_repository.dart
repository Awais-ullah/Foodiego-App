import '../data/mock_categories.dart';
import '../data/mock_foods.dart';
import '../data/mock_restaurants.dart';
import '../models/category.dart';
import '../models/food_item.dart';
import '../models/restaurant.dart';

/// Central place all screens go through to read data.
/// Currently returns static mock data, but keeping this layer
/// separate means swapping in a real API later won't require
/// touching any screen/widget code.
class FoodRepository {
  List<FoodCategory> getCategories() => mockCategories;

  List<Restaurant> getRestaurants() => mockRestaurants;

  List<FoodItem> getFoods() => mockFoods;

  List<FoodItem> getFoodsByCategory(String categoryId) {
    if (categoryId == 'all') return mockFoods;
    return mockFoods.where((f) => f.categoryId == categoryId).toList();
  }

  List<FoodItem> getFoodsByRestaurant(String restaurantId) {
    return mockFoods.where((f) => f.restaurantId == restaurantId).toList();
  }

  Restaurant? getRestaurantById(String id) {
    try {
      return mockRestaurants.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Simple "popular" subset — top-rated items, capped at 6.
  List<FoodItem> getPopularFoods() {
    final sorted = [...mockFoods]..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(6).toList();
  }

  /// Simple "recommended" subset — everything except the top-rated ones,
  /// so Home Screen doesn't show duplicate items in both sections.
  List<FoodItem> getRecommendedFoods() {
    final popularIds = getPopularFoods().map((f) => f.id).toSet();
    return mockFoods.where((f) => !popularIds.contains(f.id)).toList();
  }
}