import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/food_item.dart';

/// Holds all items currently in the cart and notifies listeners
/// whenever it changes. This is the single source of truth for
/// cart state — screens call methods here, never mutate lists directly.
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  /// Flat delivery fee applied to any non-empty order.
  /// Kept as a named constant here (single source of truth) rather
  /// than hardcoded in the UI.
  static const double deliveryFee = 2.99;

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalItemCount =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  /// Sum of (price × quantity) across all cart items.
  double get subtotal =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  /// No delivery fee charged on an empty cart.
  double get currentDeliveryFee => _items.isEmpty ? 0.0 : deliveryFee;

  /// Subtotal + delivery fee. This is the single source of truth for
  /// the final price — Cart screen and Checkout both read this getter
  /// instead of recalculating it themselves.
  double get total => subtotal + currentDeliveryFee;

  /// Adds a food item to the cart. If it's already in the cart,
  /// increases its quantity instead of creating a duplicate row.
  void addItem(FoodItem food, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((item) => item.food.id == food.id);

    if (existingIndex != -1) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(food: food, quantity: quantity));
    }
    notifyListeners();
  }

  void removeItem(String foodId) {
    _items.removeWhere((item) => item.food.id == foodId);
    notifyListeners();
  }

  void increaseQuantity(String foodId) {
    final index = _items.indexWhere((item) => item.food.id == foodId);
    if (index == -1) return;
    _items[index].quantity += 1;
    notifyListeners();
  }

  /// Decreasing below quantity 1 removes the item entirely, matching
  /// how most food-delivery apps behave (tapping "-" at qty 1 removes it).
  void decreaseQuantity(String foodId) {
    final index = _items.indexWhere((item) => item.food.id == foodId);
    if (index == -1) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity -= 1;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}