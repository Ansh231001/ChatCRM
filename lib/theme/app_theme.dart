import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color primary = Color(0xFF18675D);
  static const Color primaryContainer = Color(0xFF388075);
  static const Color onPrimary = Color(0xFFFFFFFF);
  
  static const Color secondaryContainer = Color(0xFF5DFD8A);
  static const Color onSecondaryContainer = Color(0xFF007232);
  
  static const Color tertiaryContainer = Color(0xFF007DAA); // For 'Lead' tags
  static const Color onTertiaryContainer = Color(0xFFFCFCFF);

  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // Surface Colors for Layering
  static const Color background = Color(0xFFF6FAF8);
  static const Color surface = Color(0xFFF6FAF8);
  static const Color surfaceContainerLow = Color(0xFFF0F5F2);
  static const Color surfaceContainerHighest = Color(0xFFDFE4E1);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  
  static const Color onSurface = Color(0xFF171D1B);
  static const Color onSurfaceVariant = Color(0xFF3D4946);
  static const Color outlineVariant = Color(0xFFBDC9C5);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primary,
        primaryContainer: primaryContainer,
        secondaryContainer: secondaryContainer,
        surface: surface,
        error: error,
        onPrimary: onPrimary,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
      ),
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        // Headlines use Manrope
        displayLarge: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        headlineLarge: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        headlineMedium: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        headlineSmall: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        titleLarge: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        titleMedium: GoogleFonts.manrope(color: onSurface, fontWeight: FontWeight.bold),
        
        // Body uses Inter
        bodyLarge: GoogleFonts.inter(color: onSurfaceVariant),
        bodyMedium: GoogleFonts.inter(color: onSurfaceVariant),
        bodySmall: GoogleFonts.inter(color: onSurfaceVariant),
        labelLarge: GoogleFonts.inter(color: onSurfaceVariant, fontWeight: FontWeight.w600),
        labelSmall: GoogleFonts.inter(color: onSurfaceVariant, fontWeight: FontWeight.w600),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: primary),
      ),
    );
  }
}
