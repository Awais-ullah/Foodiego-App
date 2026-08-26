import '../models/order.dart';

/// Static list of past orders for the mock Orders screen.
final List<Order> mockOrders = [
  const Order(
    id: 'ORD-1042',
    restaurantName: 'Bella Italia',
    date: 'Aug 10, 2026',
    total: 26.98,
    itemCount: 2,
    status: 'Delivered',
  ),
  const Order(
    id: 'ORD-1038',
    restaurantName: 'Sakura Sushi Bar',
    date: 'Aug 6, 2026',
    total: 30.48,
    itemCount: 2,
    status: 'Delivered',
  ),
  const Order(
    id: 'ORD-1029',
    restaurantName: 'Golden Grill House',
    date: 'Jul 29, 2026',
    total: 20.48,
    itemCount: 2,
    status: 'Delivered',
  ),
  const Order(
    id: 'ORD-1015',
    restaurantName: 'Sweet Spoon Desserts',
    date: 'Jul 20, 2026',
    total: 11.98,
    itemCount: 2,
    status: 'Delivered',
  ),
];