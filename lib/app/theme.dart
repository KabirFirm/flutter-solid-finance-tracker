import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _seed = Color(0xFF00696E);

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: brightness),
    cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.all(4)),
  );
}
