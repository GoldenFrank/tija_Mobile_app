import 'package:flutter/material.dart';

class AppColors {
  // Branding colors (Prompt 11)
  static const Color primaryBlue = Color(0xFF0066CC); // Professional blue
  static const Color accentTeal = Color(0xFF00B8A9); // Teal for CTAs
  static const Color tijaGreen = Color(0xFF2ECC71); // Brand green
  static const Color tijaBlack = Color(
    0xFF000000,
  ); // Alias for backward compatibility
  static const Color categoryEntertainment = Color(0xFFFFE66D); // Alias
  static const Color accentBlue = Color(0xFF0066CC); // Alias for primaryBlue

  // Functional colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningAmber = Color(0xFFFFC107);
  static const Color errorRed = Color(0xFFF44336);

  // Grayscale Tokens
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF121212);

  // Text colors
  static const Color textPrimary = Color(0xFF111827); // Gray 900
  static const Color textSecondary = Color(0xFF4B5563); // Gray 600
  static const Color textTertiary = Color(0xFF9CA3AF); // Gray 400

  // Category Colors (Prompt 11)
  static const Color categoryFood = Color(0xFFFF6B6B);
  static const Color categoryTransport = Color(0xFF4ECDC4);
  static const Color categoryHousing = Color(0xFF95E1D3);
  static const Color categoryUtilities = Color(0xFFF9D56E);
  static const Color categoryMobileMoney = Color(0xFFA8E6CF);
  static const Color categoryShopping = Color(0xFFFF8B94);
  static const Color categoryHealth = Color(0xFFC7CEEA);
  static const Color categoryFamily = Color(0xFFFFB7B2);
  static const Color categorySavings = Color(0xFF8ECAE6);
  static const Color categoryOther = Color(0xFF9CA3AF);

  static Color getCategoryColor(String category) {
    switch (category) {
      case 'Food & Dining':
        return categoryFood;
      case 'Transport & Travel':
        return categoryTransport;
      case 'Housing & Rent':
        return categoryHousing;
      case 'Utilities & Airtime':
        return categoryUtilities;
      case 'Mobile Money & Fees':
        return categoryMobileMoney;
      case 'Shopping':
        return categoryShopping;
      case 'Health & Medical':
        return categoryHealth;
      case 'Family & Support':
        return categoryFamily;
      case 'Savings':
        return categorySavings;
      default:
        return categoryOther;
    }
  }
}
