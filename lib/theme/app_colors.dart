import 'package:flutter/material.dart';

/// Black theme: pure black background, dark grey cards, white accents.
abstract final class AppColors {
  static const background = Color(0xFF000000);
  static const card = Color(0xFF111111);
  static const cardHigh = Color(0xFF1C1C1C);
  static const border = Color(0xFF2A2A2A);

  static const primary = Colors.white;
  static const onPrimary = Colors.black;

  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFF8C8C8C);

  static const correct = Color(0xFF22C55E);
  static const wrong = Color(0xFFEF4444);
}
