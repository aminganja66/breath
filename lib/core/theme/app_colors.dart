import 'package:flutter/material.dart';

/// Single source of truth for every color used in the app.
/// No widget should hardcode a Color literal outside of this file.
class AppColors {
  const AppColors._();

  // Pastel base palette
  static const Color lavender = Color(0xFFE3DBFF);
  static const Color lavenderDeep = Color(0xFFB8A6E8);
  static const Color mint = Color(0xFFD7F2E3);
  static const Color mintDeep = Color(0xFF9BD9B6);
  static const Color peach = Color(0xFFFFE3D3);
  static const Color peachDeep = Color(0xFFF3B58C);
  static const Color sky = Color(0xFFD6EBFB);
  static const Color skyDeep = Color(0xFF9CC9EE);
  static const Color blush = Color(0xFFFBE0EC);
  static const Color blushDeep = Color(0xFFE7A9C6);
  static const Color butter = Color(0xFFFBF3D2);
  static const Color butterDeep = Color(0xFFE6D48E);

  // Neutrals
  static const Color background = Color(0xFFFAF8FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF3A3450);
  static const Color textSecondary = Color(0xFF7A7390);
  static const Color divider = Color(0xFFEDE8F5);

  // Semantic phase colors used across session animations
  static const Color inhale = skyDeep;
  static const Color hold = lavenderDeep;
  static const Color exhale = mintDeep;

  /// Per-method accent pairing (background tint, deep accent) used for cards
  /// and the matching session animation.
  static const List<Color> methodBackgrounds = [
    lavender,
    sky,
    peach,
    mint,
    blush,
    butter,
  ];

  static const List<Color> methodAccents = [
    lavenderDeep,
    skyDeep,
    peachDeep,
    mintDeep,
    blushDeep,
    butterDeep,
  ];
}
