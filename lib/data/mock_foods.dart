import '../models/food_item.dart';

/// Static list of food/dish items, linked to categories and restaurants.
final List<FoodItem> mockFoods = [
  const FoodItem(
    id: 'f1',
    name: 'Classic Cheese Burger',
    description:
    'Juicy grilled beef patty with melted cheddar, lettuce, tomato, and our house sauce in a toasted brioche bun.',
    price: 8.99,
    rating: 4.7,
    imageUrl:
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800',
    categoryId: 'burger',
    restaurantId: 'r1',
  ),
  const FoodItem(
    id: 'f2',
    name: 'Double Bacon Burger',
    description:
    'Two beef patties, crispy bacon, caramelized onions, and smoked cheese stacked high.',
    price: 11.49,
    rating: 4.8,
    imageUrl:
    'https://images.unsplash.com/photo-1553979459-d2229ba7433b?w=800',
    categoryId: 'burger',
    restaurantId: 'r1',
  ),
  const FoodItem(
    id: 'f3',
    name: 'Margherita Pizza',
    description:
    'Wood-fired classic with San Marzano tomato sauce, fresh mozzarella, and basil.',
    price: 12.99,
    rating: 4.8,
    imageUrl:
    'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=800',
    categoryId: 'pizza',
    restaurantId: 'r2',
  ),
  const FoodItem(
    id: 'f4',
    name: 'Pepperoni Pizza',
    description:
    'A generous layer of spicy pepperoni over melted mozzarella and rich tomato sauce.',
    price: 13.99,
    rating: 4.9,
    imageUrl:
    'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=800',
    categoryId: 'pizza',
    restaurantId: 'r2',
  ),
  const FoodItem(
    id: 'f5',
    name: 'Salmon Nigiri Set',
    description:
    'Eight pieces of fresh salmon nigiri, hand-pressed over seasoned sushi rice.',
    price: 15.99,
    rating: 4.9,
    imageUrl:
    'https://images.unsplash.com/photo-1611143669185-af224c5e3252?w=800',
    categoryId: 'sushi',
    restaurantId: 'r3',
  ),
  const FoodItem(
    id: 'f6',
    name: 'Dragon Roll',
    description:
    'Tempura shrimp, cucumber, and avocado, topped with eel and drizzled with unagi sauce.',
    price: 14.49,
    rating: 4.8,
    imageUrl:
    'https://images.unsplash.com/photo-1617196034183-421b4917c92d?w=800',
    categoryId: 'sushi',
    restaurantId: 'r3',
  ),
  const FoodItem(
    id: 'f7',
    name: 'Chocolate Lava Cake',
    description:
    'Warm, rich chocolate cake with a molten center, served with vanilla ice cream.',
    price: 6.99,
    rating: 4.9,
    imageUrl:
    'https://images.unsplash.com/photo-1624353365286-3f8d62daad51?w=800',
    categoryId: 'dessert',
    restaurantId: 'r4',
  ),
  const FoodItem(
    id: 'f8',
    name: 'Iced Caramel Latte',
    description:
    'Smooth espresso, cold milk, and house-made caramel syrup over ice.',
    price: 4.99,
    rating: 4.6,
    imageUrl:
    'https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=800',
    categoryId: 'drinks',
    restaurantId: 'r4',
  ),
  const FoodItem(
    id: 'f9',
    name: 'Spicy Ramen Noodles',
    description:
    'Rich miso broth with wavy egg noodles, soft-boiled egg, scallions, and chili oil.',
    price: 9.99,
    rating: 4.8,
    imageUrl:
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=800',
    categoryId: 'noodles',
    restaurantId: 'r3',
  ),
  const FoodItem(
    id: 'f10',
    name: 'Pad Thai Noodles',
    description:
    'Stir-fried rice noodles with shrimp, tofu, bean sprouts, and crushed peanuts.',
    price: 10.49,
    rating: 4.7,
    imageUrl:
    'https://images.unsplash.com/photo-1600628421066-f6bda6a7b976?w=800',
    categoryId: 'noodles',
    restaurantId: 'r3',
  ),
];