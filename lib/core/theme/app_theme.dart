// core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {

  static const Color primaryColor = Color(0xFF10B981); 
  static const Color secondaryColor = Color(0xFF3B82F6); 
  static const Color accentColor = Color(0xFFF59E0B); 
  static const Color backgroundColor = Color(0xFF0A0E27); 
  static const Color surfaceColor = Color(0xFF1E293B); 
  static const Color errorColor = Color(0xFFEF4444); 

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundColor,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        tertiary: accentColor,
        error: errorColor,
        surface: surfaceColor,
        background: backgroundColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          fontFamily: 'ComicNeue',
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          fontFamily: 'ComicNeue',
        ),
      ),
    );
  }
}