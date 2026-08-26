import 'package:flutter/material.dart';

/// Centralized color palette for FoodieGo.
/// Warm, food-inspired primary with a clean neutral background.
class AppColors {
  AppColors._(); // prevent instantiation

  // Brand
  static const Color primary = Color(0xFFFF6B35); // warm orange
  static const Color primaryDark = Color(0xFFE85A2A);
  static const Color secondary = Color(0xFFFFB562); // soft amber accent

  // Backgrounds
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF3F3F5);

  // Text
  static const Color textPrimary = Color(0xFF1F1B16);
  static const Color textSecondary = Color(0xFF6F6A64);
  static const Color textHint = Color(0xFFA7A29B);

  // Status / semantic
  static const Color success = Color(0xFF3CB371);
  static const Color error = Color(0xFFE53935);
  static const Color rating = Color(0xFFFFA726);

  // Borders / dividers
  static const Color border = Color(0xFFEDEBE8);
}