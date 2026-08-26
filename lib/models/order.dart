/// Represents a past order shown in the mock Orders history.
/// No real backend — this is static display data only.
class Order {
  final String id;
  final String restaurantName;
  final String date;
  final double total;
  final int itemCount;
  final String status;

  const Order({
    required this.id,
    required this.restaurantName,
    required this.date,
    required this.total,
    required this.itemCount,
    required this.status,
  });
}