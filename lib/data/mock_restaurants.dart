import '../models/restaurant.dart';

/// Static list of restaurants used throughout the app.
final List<Restaurant> mockRestaurants = [
  const Restaurant(
    id: 'r1',
    name: 'Golden Grill House',
    coverImageUrl:
    'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
    rating: 4.7,
    location: 'Downtown, 1.2 km',
    cuisineTag: 'Burgers • American',
    deliveryTimeMinutes: 25,
  ),
  const Restaurant(
    id: 'r2',
    name: 'Bella Italia',
    coverImageUrl:
    'https://images.unsplash.com/photo-1552566626-52f8b828add9?w=800',
    rating: 4.8,
    location: 'Midtown, 2.0 km',
    cuisineTag: 'Pizza • Italian',
    deliveryTimeMinutes: 30,
  ),
  const Restaurant(
    id: 'r3',
    name: 'Sakura Sushi Bar',
    coverImageUrl:
    'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=800',
    rating: 4.9,
    location: 'Eastside, 3.4 km',
    cuisineTag: 'Sushi • Japanese',
    deliveryTimeMinutes: 35,
  ),
  const Restaurant(
    id: 'r4',
    name: 'Sweet Spoon Desserts',
    coverImageUrl:
    'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=800',
    rating: 4.6,
    location: 'Uptown, 1.8 km',
    cuisineTag: 'Dessert • Bakery',
    deliveryTimeMinutes: 20,
  ),
];