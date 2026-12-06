import 'package:flutter/material.dart';

/// Maps the plain values stored on a category to Flutter types.
///
/// Icons are looked up by key from a const map so icon tree-shaking keeps
/// working (an `IconData` built from a stored code point would break it).
abstract final class CategoryStyle {
  static const icons = <String, IconData>{
    'cart': Icons.shopping_cart_outlined,
    'restaurant': Icons.restaurant_outlined,
    'car': Icons.directions_car_outlined,
    'home': Icons.home_outlined,
    'receipt': Icons.receipt_outlined,
    'health': Icons.favorite_border,
    'movie': Icons.movie_outlined,
    'bag': Icons.shopping_bag_outlined,
    'work': Icons.work_outline,
    'laptop': Icons.laptop_outlined,
    'gift': Icons.card_giftcard_outlined,
    'school': Icons.school_outlined,
    'pets': Icons.pets_outlined,
    'travel': Icons.flight_outlined,
    'sport': Icons.fitness_center_outlined,
    'phone': Icons.phone_android_outlined,
    'savings': Icons.savings_outlined,
    'other': Icons.category_outlined,
  };

  static const colors = <int>[
    0xFF2E7D32,
    0xFF1565C0,
    0xFFEF6C00,
    0xFF6A1B9A,
    0xFF00838F,
    0xFFC62828,
    0xFFAD1457,
    0xFF4E342E,
    0xFF558B2F,
    0xFF37474F,
  ];

  static IconData iconFor(String key) => icons[key] ?? Icons.category_outlined;

  /// The icon colour for a category colour: shifted towards the theme's
  /// text colour so every palette colour keeps 3:1 contrast against its
  /// tinted circle (checked by `category_style_test.dart`). Stored colours
  /// stay as chosen; only the drawing adapts.
  static Color foregroundFor(Color color, Brightness brightness) =>
      switch (brightness) {
        Brightness.light => Color.lerp(color, Colors.black, 0.25)!,
        Brightness.dark => Color.lerp(color, Colors.white, 0.5)!,
      };

  /// The tinted circle behind a category icon.
  static Color backgroundFor(Color color) => color.withValues(alpha: 0.15);
}
