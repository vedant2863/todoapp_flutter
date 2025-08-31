import 'package:flutter/material.dart';

class AppColors {
  // 🌈 Brand Gradient
  static const primary = Color(0xFF6A11CB); // Purple
  static const accent = Color(0xFF2575FC); // Blue
  static const gradient = [primary, accent];

  // 🌞 Light Mode
  static const backgroundLight = Colors.white;
  static const surfaceLight = Color(0xFFF4F6FA);
  static const buttonLight = Color(0xFF2575FC);
  static const textLightPrimary = Color(0xFF1A1A1A);
  static const textLightSecondary = Color(0xFF4F4F4F);
  static const borderLight = Color(0xFFE0E0E0);
  static const iconLight = Color(0xFF2575FC);

  // 🌙 Dark Mode
  static const backgroundDark = Color(0xFF121212);
  static const surfaceDark = Color(0xFF1E1E1E);
  static const buttonDark = Color(0xFF6A11CB);
  static const textDarkPrimary = Colors.white;
  static const textDarkSecondary = Colors.white70;
  static const borderDark = Color(0xFF333333);
  static const iconDark = Colors.white;

  // ✅ Semantic Colors
  static const success = Color(0xFF4CAF50);
  static const warning = Color(0xFFFFC107);
  static const error = Color(0xFFF44336);
}
