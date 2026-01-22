import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// AppTheme - Design tokens from Tailwind CSS config
/// 
/// Original Tailwind config:
/// ```
/// colors: {
///   primary: "#ffffff",
///   "background-light": "#ffffff",
///   "muted-gray": "#4a4a4a",
/// },
/// fontFamily: {
///   sans: ["Inter", "sans-serif"],
///   mono: ["JetBrains Mono", "monospace"],
/// },
/// borderRadius: {
///   DEFAULT: "0px",
/// }
/// ```

class AppTheme {
  // Primary Colors
  static const Color primary = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color mutedGray = Color(0xFF4A4A4A);

  // Text Colors
  static const Color textBlack = Color(0xFF000000);
  static const Color gray900 = Color(0xFF111827);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray50 = Color(0xFFF9FAFB);

  // Border Radius - Default 0px
  static const double borderRadiusDefault = 0.0;

  // Spacing (Tailwind rem to px: 1rem = 16px)
  static const double spacing1 = 4;   // 0.25rem
  static const double spacing2 = 8;   // 0.5rem
  static const double spacing3 = 12;  // 0.75rem
  static const double spacing4 = 16;  // 1rem
  static const double spacing5 = 20;  // 1.25rem
  static const double spacing6 = 24;  // 1.5rem
  static const double spacing8 = 32;  // 2rem
  static const double spacing10 = 40; // 2.5rem
  static const double spacing12 = 48; // 3rem
  static const double spacing16 = 64; // 4rem

  // Text Styles - Inter font
  static TextStyle get heading1 => GoogleFonts.inter(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        color: textBlack,
        height: 1.1,
        letterSpacing: -0.5,
      );

  static TextStyle get heading1Gray => GoogleFonts.inter(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        color: gray400,
        height: 1.1,
        letterSpacing: -0.5,
      );

  static TextStyle get bodyLarge => GoogleFonts.inter(
        fontSize: 19,
        fontWeight: FontWeight.w500,
        color: textBlack,
        height: 1.4,
      );

  static TextStyle get buttonText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        letterSpacing: 14 * 0.2, // tracking-[0.2em]
      );

  static TextStyle get footerText => GoogleFonts.jetBrainsMono(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: gray400,
        letterSpacing: 10 * 0.15, // letter-spacing: 0.15em
      );

  // Theme Data
  static ThemeData get lightTheme => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: backgroundLight,
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: textBlack,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
        ),
        dialogTheme: const DialogTheme(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
        ),
      );
}
