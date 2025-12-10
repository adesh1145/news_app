import 'package:flutter/material.dart';

/// App color palette with light and dark theme variants
class AppColors {
  AppColors._();

  // Primary Colors - Vibrant Blue
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF60A5FA);

  // Secondary Colors - Elegant Purple
  static const Color secondaryLight = Color(0xFF8B5CF6);
  static const Color secondaryDark = Color(0xFFA78BFA);

  // Accent Colors - Coral/Orange
  static const Color accentLight = Color(0xFFF97316);
  static const Color accentDark = Color(0xFFFB923C);

  // Background Colors
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color backgroundDark = Color(0xFF0F172A);

  // Surface Colors
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E293B);

  // Card Colors
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF334155);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF1E293B);
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textSecondaryDark = Color(0xFF94A3B8);

  // Error Colors
  static const Color errorLight = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFFF87171);

  // Success Colors
  static const Color successLight = Color(0xFF16A34A);
  static const Color successDark = Color(0xFF4ADE80);

  // Warning Colors
  static const Color warningLight = Color(0xFFEAB308);
  static const Color warningDark = Color(0xFFFACC15);

  // Divider Colors
  static const Color dividerLight = Color(0xFFE2E8F0);
  static const Color dividerDark = Color(0xFF475569);

  // Shimmer Colors
  static const Color shimmerBaseLight = Color(0xFFE2E8F0);
  static const Color shimmerHighlightLight = Color(0xFFF1F5F9);
  static const Color shimmerBaseDark = Color(0xFF334155);
  static const Color shimmerHighlightDark = Color(0xFF475569);

  // Category Colors
  static const Map<String, Color> categoryColors = {
    'business': Color(0xFF3B82F6),
    'technology': Color(0xFF8B5CF6),
    'sports': Color(0xFF22C55E),
    'entertainment': Color(0xFFF97316),
    'health': Color(0xFFEC4899),
    'science': Color(0xFF06B6D4),
    'general': Color(0xFF64748B),
  };
}
