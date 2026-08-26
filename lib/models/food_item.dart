/// Represents a single food/dish item.
class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;
  final String categoryId;
  final String restaurantId;

  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.categoryId,
    required this.restaurantId,
  });
}