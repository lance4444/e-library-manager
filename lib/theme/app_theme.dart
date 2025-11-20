import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Theme colors
  static const Color darkBg = Color(0xFF0D0D0D);
  static const Color cardBg = Color(0xFF1C1C1C);
  static const Color accentGold = Color(0xFFD4A574);
  static const Color accentOrange = Color(0xFFE89A3C);
  static const Color textPrimary = Color(0xFFD4A574);
  static const Color textSecondary = Color(0xFF8B8B8B);
  static const Color borderColor = Color(0xFF2D2D2D);
  static const Color inputBg = Color(0xFF1A1A1A);

  // Alternative themes
  static const Map<String, Map<String, Color>> themes = {
    'golden': {
      'primary': Color(0xFFD4A574),
      'secondary': Color(0xFFE89A3C),
      'bg': Color(0xFF0D0D0D),
      'card': Color(0xFF1C1C1C),
    },
    'blue': {
      'primary': Color(0xFF4A9EFF),
      'secondary': Color(0xFF1E88E5),
      'bg': Color(0xFF0A0E1A),
      'card': Color(0xFF1A1F2E),
    },
    'purple': {
      'primary': Color(0xFFB794F6),
      'secondary': Color(0xFF9F7AEA),
      'bg': Color(0xFF0F0A1A),
      'card': Color(0xFF1F1A2E),
    },
    'green': {
      'primary': Color(0xFF68D391),
      'secondary': Color(0xFF48BB78),
      'bg': Color(0xFF0A1A0F),
      'card': Color(0xFF1A2E1F),
    },
    'red': {
      'primary': Color(0xFFFC8181),
      'secondary': Color(0xFFF56565),
      'bg': Color(0xFF1A0A0A),
      'card': Color(0xFF2E1A1A),
    },
    'pink': {
      'primary': Color(0xFFF687B3),
      'secondary': Color(0xFFED64A6),
      'bg': Color(0xFF1A0A14),
      'card': Color(0xFF2E1A24),
    },
    'cyan': {
      'primary': Color(0xFF4FD1C5),
      'secondary': Color(0xFF38B2AC),
      'bg': Color(0xFF0A1A1A),
      'card': Color(0xFF1A2E2E),
    },
    'orange': {
      'primary': Color(0xFFFBD38D),
      'secondary': Color(0xFFF6AD55),
      'bg': Color(0xFF1A1209),
      'card': Color(0xFF2E2419),
    },
    'indigo': {
      'primary': Color(0xFF7C3AED),
      'secondary': Color(0xFF6366F1),
      'bg': Color(0xFF0A0A1A),
      'card': Color(0xFF1A1A2E),
    },
  };

  static TextTheme getTextTheme() {
    return TextTheme(
      headlineLarge: GoogleFonts.inter(
        fontSize: 42,
        fontWeight: FontWeight.w800,
        color: textPrimary,
        letterSpacing: 0.5,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: 0.3,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
    );
  }

  static ThemeData getDarkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      colorScheme: ColorScheme.dark(
        primary: accentGold,
        secondary: accentOrange,
        background: darkBg,
        surface: cardBg,
      ),
      textTheme: getTextTheme(),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: accentGold, width: 2),
        ),
        labelStyle: GoogleFonts.inter(
          color: textSecondary,
          fontSize: 18,
        ),
        hintStyle: GoogleFonts.inter(
          color: textSecondary.withOpacity(0.6),
          fontSize: 18,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentOrange,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      cardTheme: CardTheme(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: borderColor),
        ),
      ),
      useMaterial3: true,
    );
  }
}
