import 'package:flutter/material.dart';

class AppColors {
  // Red Theme - Modern & Professional
  static const Color primary = Color(0xFFDC3545);           // Vibrant Red
  static const Color primaryDark = Color(0xFFC82333);       // Dark Red
  static const Color secondary = Color(0xFFEC407A);         // Pink Accent
  static const Color error = Color(0xFF8B0000);             // Dark Red for errors
  static const Color success = Color(0xFF28A745);           // Green (unchanged)
  static const Color warning = Color(0xFFFFA500);           // Orange (unchanged)
  static const Color background = Color(0xFFFAF9F8);        // Off-white with warm tone
  static const Color surface = Color(0xFFFFFFFF);           // Pure white
  static const Color textPrimary = Color(0xFF1A1A1A);       // Almost black
  static const Color textSecondary = Color(0xFF6C757D);     // Medium gray

  // Status colors - Red theme compatible
  static const Color draftColor = Color(0xFF95A5A6);        // Light Gray
  static const Color submittedColor = Color(0xFFDC3545);    // Red
  static const Color approvedColor = Color(0xFF28A745);     // Green
  static const Color rejectedColor = Color(0xFF8B0000);     // Dark Red
  static const Color partiallySettledColor = Color(0xFFFFA500); // Orange
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
}

class AppRadius {
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
}

class AppFonts {
  static const double displayLarge = 32.0;
  static const double displayMedium = 28.0;
  static const double headlineLarge = 24.0;
  static const double headlineMedium = 20.0;
  static const double headlineSmall = 16.0;
  static const double titleLarge = 14.0;
  static const double bodyLarge = 14.0;
  static const double bodyMedium = 12.0;
  static const double bodySmall = 10.0;
}
