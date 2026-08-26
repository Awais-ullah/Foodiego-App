import 'package:flutter/material.dart';
import '../models/category.dart';

/// Static list of food categories shown on the Home Screen.
final List<FoodCategory> mockCategories = [
  const FoodCategory(id: 'all', name: 'All', icon: Icons.grid_view_rounded),
  const FoodCategory(id: 'burger', name: 'Burger', icon: Icons.lunch_dining_rounded),
  const FoodCategory(id: 'pizza', name: 'Pizza', icon: Icons.local_pizza_rounded),
  const FoodCategory(id: 'sushi', name: 'Sushi', icon: Icons.set_meal_rounded),
  const FoodCategory(id: 'dessert', name: 'Dessert', icon: Icons.icecream_rounded),
  const FoodCategory(id: 'drinks', name: 'Drinks', icon: Icons.local_cafe_rounded),
  const FoodCategory(id: 'noodles', name: 'Noodles', icon: Icons.ramen_dining_rounded),
];