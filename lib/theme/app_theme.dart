import 'package:flutter/material.dart';

/// A sleek and modern theme for an OTT Live Audio & Music App.
///
/// Features:
/// - Dark glassmorphism-inspired design
/// - Vibrant primary accents
/// - Consistent spacing and elevation
/// - Modern typography hierarchy
class AppTheme {
  // --- Colors ---
  static const Color primaryColor = Color(0xFF6366F1); // Modern Indigo
  static const Color accentColor = Color(0xFF06B6D4); // Cyan for highlights
  static const Color backgroundColor = Color(0xFFFFFFFF); // Pure White
  static const Color surfaceColor = Color(0xFFF8FAFC); // Very Light Surface
  static const Color cardColor = Color(0xFFFFFFFF); // Elevated Surface
  
  static const Color textPrimary = Color(0xFF0F172A); // Deep Navy/Black
  static const Color textSecondary = Color(0xFF64748B); // Slate Gray
  static const Color textMuted = Color(0xFF94A3B8); // Light Slate
  
  static const Color errorColor = Color(0xFFEF4444);
  static const Color successColor = Color(0xFF10B981);

  // --- Gradients ---
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, Color(0xFF6366F1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [surfaceColor, Color(0xFF09090B)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // --- Spacing & Gaps ---
  static const double screenPadding = 20.0;
  static const double elementGap = 16.0;
  static const double sectionGap = 32.0;
  static const double borderRadius = 24.0;

  static const EdgeInsets defaultPadding = EdgeInsets.symmetric(
    horizontal: screenPadding,
    vertical: 16.0,
  );

  // --- Theme Data ---
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: accentColor,
        surface: surfaceColor,
        error: errorColor,
        onPrimary: Colors.white,
        onSurface: textPrimary,
      ),

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textPrimary,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),

      // Text Theme
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: textPrimary,
          letterSpacing: -1.0,
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: textPrimary, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14, color: textSecondary, height: 1.4),
        labelSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textMuted,
          letterSpacing: 0.5,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: Colors.black.withAlpha(13), width: 1),
        ),
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          elevation: 0,
        ),
      ),

      // Dialog / Popup Theme
      dialogTheme: DialogThemeData(
        backgroundColor: backgroundColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: backgroundColor,
        modalBackgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),
    );
  }

  // --- Custom Component Designs ---

  /// Header Design (Title + Tagline)
  static Widget buildHeader({
    required String title,
    String? tagline,
    CrossAxisAlignment alignment = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(title, style: darkTheme.textTheme.displayLarge),
        if (tagline != null) ...[
          const SizedBox(height: 8),
          Text(
            tagline,
            style: darkTheme.textTheme.titleMedium?.copyWith(
              color: accentColor.withAlpha(204),
              letterSpacing: 1.2,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  /// Modern Music/Podcast Card Decoration
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: cardColor,
    borderRadius: BorderRadius.circular(borderRadius),
    border: Border.all(color: Colors.black.withAlpha(13)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withAlpha(13),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );

  /// Glassmorphic effect for player or popups
  static BoxDecoration get glassDecoration => BoxDecoration(
    color: Colors.white.withAlpha(204),
    borderRadius: BorderRadius.circular(borderRadius),
    border: Border.all(color: Colors.white.withAlpha(128)),
  );

  /// Description text style helper
  static TextStyle get descriptionStyle => darkTheme.textTheme.bodyMedium!
      .copyWith(color: textSecondary, height: 1.6);

  /// Spacing Widgets
  static Widget get verticalGap => const SizedBox(height: elementGap);
  static Widget get horizontalGap => const SizedBox(width: elementGap);
  static Widget get sectionVerticalGap => const SizedBox(height: sectionGap);
}
