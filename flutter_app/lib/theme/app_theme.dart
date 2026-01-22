import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color primaryBlack = Color(0xFF000000);
  static const Color primaryGray = Color(0xFF6B7280);
  static const Color textDark = Color(0xFF374151);
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color background = Color(0xFFFFFFFF);
  static const Color buttonDark = Color(0xFF1A1A1A);

  // Text Styles
  static TextStyle get headingPrimary => GoogleFonts.inter(
        fontSize: 48,
        fontWeight: FontWeight.w800,
        color: primaryBlack,
        height: 1.1,
      );

  static TextStyle get headingSecondary => GoogleFonts.inter(
        fontSize: 48,
        fontWeight: FontWeight.w800,
        color: primaryGray,
        height: 1.1,
      );

  static TextStyle get bodyText => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: textDark,
        height: 1.5,
      );

  static TextStyle get buttonText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 2,
        color: Colors.white,
      );

  static TextStyle get footerText => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.5,
        color: textLight,
      );

  // Theme Data
  static ThemeData get lightTheme => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlack,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: background,
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlack,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      );
}
