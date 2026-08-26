import 'package:flutter/material.dart';

/// Represents a food category shown as a filter chip on the Home Screen.
class FoodCategory {
  final String id;
  final String name;
  final IconData icon;

  const FoodCategory({
    required this.id,
    required this.name,
    required this.icon,
  });
}