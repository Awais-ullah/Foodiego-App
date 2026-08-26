import 'food_item.dart';

/// Represents a food item placed in the cart, with a quantity.
class CartItem {
  final FoodItem food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1,
  });

  double get totalPrice => food.price * quantity;
}