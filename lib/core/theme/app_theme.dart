import 'package:flutter/material.dart';
import '../config/flavor_config.dart';

class AppTheme {
  static Color _colorFromHex(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return Color(int.parse(hexColor, radix: 16));
  }

  static ThemeData fromFlavor(FlavorConfig config) {
    final primaryColor = _colorFromHex(config.theme.primaryColorHex);
    final secondaryColor = _colorFromHex(config.theme.secondaryColorHex);
    final isDark = config.theme.isDark;

    return ThemeData(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        secondary: secondaryColor,
        brightness: isDark ? Brightness.dark : Brightness.light,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white, // Or adapt based on brightness
      ),
      useMaterial3: true,
    );
  }
}
