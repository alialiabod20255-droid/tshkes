import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Medical Theme
  static const Color primary = Color(0xFF2E7D8F); // Medical Blue
  static const Color primaryLight = Color(0xFF4A9BAE);
  static const Color primaryDark = Color(0xFF1F5A6B);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF00BCD4); // Cyan
  static const Color secondaryLight = Color(0xFF33C9DC);
  static const Color secondaryDark = Color(0xFF0097A7);
  
  // Accent Colors
  static const Color accent = Color(0xFF4CAF50); // Green for success/healthy
  static const Color accentLight = Color(0xFF66BB6A);
  static const Color accentDark = Color(0xFF388E3C);
  
  // Background Colors
  static const Color background = Color(0xFFF8FAFB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1A202C);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textTertiary = Color(0xFFA0AEC0);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  
  // Status Colors
  static const Color success = Color(0xFF10B981); // Green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Red
  static const Color info = Color(0xFF3B82F6); // Blue
  
  // Medical Specific Colors
  static const Color healthy = Color(0xFF10B981); // Green
  static const Color mild = Color(0xFFF59E0B); // Yellow
  static const Color moderate = Color(0xFFFF8C00); // Orange
  static const Color severe = Color(0xFFEF4444); // Red
  static const Color critical = Color(0xFF991B1B); // Dark Red
  
  // UI Element Colors
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFE2E8F0);
  static const Color shadow = Color(0x1A000000);
  static const Color overlay = Color(0x80000000);
  
  // Input Colors
  static const Color inputBackground = Color(0xFFF7FAFC);
  static const Color inputBorder = Color(0xFFE2E8F0);
  static const Color inputFocused = Color(0xFF2E7D8F);
  
  // Card Colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardShadow = Color(0x0F000000);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryDark],
  );
  
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [success, Color(0xFF059669)],
  );
  
  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [warning, Color(0xFFD97706)],
  );
  
  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [error, Color(0xFFDC2626)],
  );
  
  // Disease Severity Colors
  static const Map<String, Color> severityColors = {
    'normal': healthy,
    'mild': mild,
    'moderate': moderate,
    'severe': severe,
    'critical': critical,
  };
  
  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF2E7D8F),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
    Color(0xFF06B6D4),
    Color(0xFF84CC16),
  ];
}