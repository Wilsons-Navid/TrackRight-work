import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Flyer-extracted palette (approx): deep navy, teal, slate, warm accent.
const seed = Color(0xFF103880);   // deep navy
const accent = Color(0xFF207870); // teal
const warn = Color(0xFFF39A2E);   // orange accent
const surfaceLight = Color(0xFFF8F8F8);
const surfaceAlt   = Color(0xFFE0F0F8);
const slate        = Color(0xFF486088);

final _baseTextTheme = GoogleFonts.interTextTheme();

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      primary: seed,
      secondary: accent,
      tertiary: warn,
      brightness: Brightness.light,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: surfaceLight,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: _baseTextTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      textTheme: _baseTextTheme,
      useMaterial3: true,
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      primary: seed,
      secondary: accent,
      tertiary: warn,
      brightness: Brightness.dark,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF0B1220),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      textTheme: _baseTextTheme,
      useMaterial3: true,
    );
  }
}
