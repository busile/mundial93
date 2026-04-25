import 'package:flutter/material.dart';

const cityColors = {
  'Fort Lauderdale': Color(0xFF00897B),
  'Orlando': Color(0xFFF57C00),
  'Boston': Color(0xFFC62828),
  'New York': Color(0xFF455A64),
};

Color cityColor(String city) => cityColors[city] ?? const Color(0xFF455A64);

final appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF1A237E),
    brightness: Brightness.light,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1A237E),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  cardTheme: CardThemeData(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
);
