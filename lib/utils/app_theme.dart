import 'package:flutter/material.dart';

class AppTheme {
  // Light theme colors
  static const Color primaryLight = Color(0xFF5E84E8);
  static const Color accentLight = Color(0xFF91B1FF);
  static const Color backgroundLight = Color(0xFFF2F5FE);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF2C3E50);
  static const Color textSecondaryLight = Color(0xFF718093);

  // Dark theme colors
  static const Color primaryDark = Color(0xFF5E84E8);
  static const Color accentDark = Color(0xFF91B1FF);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color cardDark = Color(0xFF1E1E1E);
  static const Color textPrimaryDark = Color(0xFFF8F9FA);
  static const Color textSecondaryDark = Color(0xFFABB2BF);

  // Success/error colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE57373);

  // Timer colors
  static const Color focusColor = Color(0xFF5E84E8);
  static const Color breakColor = Color(0xFF4CAF50);

  // Theme data
  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryLight,
    scaffoldBackgroundColor: backgroundLight,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    cardColor: cardLight,
    colorScheme: ColorScheme.light(
      primary: primaryLight,
      secondary: accentLight,
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        color: textPrimaryLight,
        fontWeight: FontWeight.bold,
        fontSize: 24,
      ),
      titleMedium: TextStyle(
        color: textPrimaryLight,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
      bodyMedium: TextStyle(
        color: textSecondaryLight,
        fontSize: 16,
      ),
      labelLarge: TextStyle(
        color: textPrimaryLight,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundLight,
      elevation: 0,
      iconTheme: IconThemeData(color: textPrimaryLight),
      titleTextStyle: TextStyle(
        color: textPrimaryLight,
        fontWeight: FontWeight.bold,
        fontSize: 20,
        fontFamily: 'Poppins',
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: primaryDark,
    scaffoldBackgroundColor: backgroundDark,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    cardColor: cardDark,
    colorScheme: ColorScheme.dark(
      primary: primaryDark,
      secondary: accentDark,
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        color: textPrimaryDark,
        fontWeight: FontWeight.bold,
        fontSize: 24,
      ),
      titleMedium: TextStyle(
        color: textPrimaryDark,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
      bodyMedium: TextStyle(
        color: textSecondaryDark,
        fontSize: 16,
      ),
      labelLarge: TextStyle(
        color: textPrimaryDark,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundDark,
      elevation: 0,
      iconTheme: IconThemeData(color: textPrimaryDark),
      titleTextStyle: TextStyle(
        color: textPrimaryDark,
        fontWeight: FontWeight.bold,
        fontSize: 20,
        fontFamily: 'Poppins',
      ),
    ),
  );
}
