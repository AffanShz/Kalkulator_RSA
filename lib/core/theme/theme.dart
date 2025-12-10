import 'package:flutter/material.dart';

class AppColors {
  // Dust Grey: #DAD7CD
  static const Color dustGrey = Color(0xFFDAD7CD);

  // Dry Sage: #A3B18A
  static const Color drySage = Color(0xFFA3B18A);

  // Fern: #588157
  static const Color fern = Color(0xFF588157);

  // Hunter Green: #3A5A40
  static const Color hunterGreen = Color(0xFF3A5A40);

  // Pine Teal: #344E41
  static const Color pineTeal = Color(0xFF344E41);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.dustGrey,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.fern,
        primary: AppColors.hunterGreen,
        secondary: AppColors.drySage,
        surface: AppColors.dustGrey,
        onSurface: AppColors.pineTeal,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.hunterGreen,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.pineTeal,
        selectedItemColor: AppColors.dustGrey,
        unselectedItemColor: AppColors.drySage,
        type: BottomNavigationBarType.fixed,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withAlpha(200),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.drySage),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.hunterGreen, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        labelStyle: const TextStyle(color: AppColors.hunterGreen),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.hunterGreen,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.only(bottom: 16),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppColors.pineTeal,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: TextStyle(
          color: AppColors.pineTeal,
          fontWeight: FontWeight.bold,
        ),
        titleLarge: TextStyle(
          color: AppColors.pineTeal,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: AppColors.pineTeal),
        bodyMedium: TextStyle(color: AppColors.pineTeal),
      ),
    );
  }
}
