import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// App typography system using Google Fonts
class AppTextStyles {
  AppTextStyles._();

  // Display Styles
  static TextStyle displayLarge({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle displayMedium({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 45,
    fontWeight: FontWeight.w400,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle displaySmall({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: FontWeight.w400,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  // Headline Styles
  static TextStyle headlineLarge({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle headlineMedium({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle headlineSmall({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  // Title Styles
  static TextStyle titleLarge({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle titleMedium({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle titleSmall({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  // Body Styles
  static TextStyle bodyLarge({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle bodyMedium({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle bodySmall({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
  );

  // Label Styles
  static TextStyle labelLarge({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle labelMedium({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
  );

  static TextStyle labelSmall({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
  );

  // Custom Article Styles
  static TextStyle articleTitle({bool isDark = false}) => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
  );

  static TextStyle articleDescription({bool isDark = false}) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: isDark
            ? AppColors.textSecondaryDark
            : AppColors.textSecondaryLight,
      );

  static TextStyle categoryLabel({bool isDark = false}) => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
  );

  // Get TextTheme for ThemeData
  static TextTheme getTextTheme({bool isDark = false}) => TextTheme(
    displayLarge: displayLarge(isDark: isDark),
    displayMedium: displayMedium(isDark: isDark),
    displaySmall: displaySmall(isDark: isDark),
    headlineLarge: headlineLarge(isDark: isDark),
    headlineMedium: headlineMedium(isDark: isDark),
    headlineSmall: headlineSmall(isDark: isDark),
    titleLarge: titleLarge(isDark: isDark),
    titleMedium: titleMedium(isDark: isDark),
    titleSmall: titleSmall(isDark: isDark),
    bodyLarge: bodyLarge(isDark: isDark),
    bodyMedium: bodyMedium(isDark: isDark),
    bodySmall: bodySmall(isDark: isDark),
    labelLarge: labelLarge(isDark: isDark),
    labelMedium: labelMedium(isDark: isDark),
    labelSmall: labelSmall(isDark: isDark),
  );
}
