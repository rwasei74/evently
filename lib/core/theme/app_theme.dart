import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

class AppTheme {
  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.lightPrimary,
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        secondary: AppColors.lightPrimary,
        surface: AppColors.lightInputs,
        error: AppColors.lightRed,
        onPrimary: AppColors.white,
        onSurface: AppColors.lightMainText,
      ),
      textTheme: TextTheme(
        headlineMedium: AppTextStyles.heading20Bold(color: AppColors.lightPrimary),
        bodyLarge: AppTextStyles.body16Medium(color: AppColors.lightMainText),
        bodyMedium: AppTextStyles.body14Regular(color: AppColors.lightSecText),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightPrimary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.darkPrimary,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        secondary: AppColors.darkPrimary,
        surface: AppColors.darkInputs,
        error: AppColors.darkRed,
        onPrimary: AppColors.white,
        onSurface: AppColors.darkMainText,
      ),
      textTheme: TextTheme(
        headlineMedium: AppTextStyles.heading20Bold(color: AppColors.darkPrimary),
        bodyLarge: AppTextStyles.body16Medium(color: AppColors.darkMainText),
        bodyMedium: AppTextStyles.body14Regular(color: AppColors.darkSecText),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkPrimary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
