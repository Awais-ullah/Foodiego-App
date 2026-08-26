/// Represents a restaurant listing.
class Restaurant {
  final String id;
  final String name;
  final String coverImageUrl;
  final double rating;
  final String location;
  final String cuisineTag;
  final int deliveryTimeMinutes;

  const Restaurant({
    required this.id,
    required this.name,
    required this.coverImageUrl,
    required this.rating,
    required this.location,
    required this.cuisineTag,
    required this.deliveryTimeMinutes,
  });
}