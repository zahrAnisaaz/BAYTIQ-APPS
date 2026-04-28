import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ─── Color Palette ───────────────────────────────────────────────────────
  // Deep Indigo (batik asli warna nila) + Warm Terracotta accent
  static const Color primary = Color(0xFF1A1040);       // deep indigo
  static const Color primaryLight = Color(0xFF2D1B69);
  static const Color accent = Color(0xFFD4853A);         // terracotta/batik gold
  static const Color accentLight = Color(0xFFF0B060);
  static const Color background = Color(0xFFFAF7F2);     // warm cream
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F0E8);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF1A1040);
  static const Color textSecondary = Color(0xFF7A6E85);
  static const Color divider = Color(0xFFE8E0D5);
  static const Color success = Color(0xFF2ECC71);
  static const Color error = Color(0xFFE74C3C);

  // ─── Gradients ───────────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1A1040), Color(0xFF2D1B69)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFD4853A), Color(0xFFF0B060)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF5F0E8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ─── Typography ──────────────────────────────────────────────────────────
  static TextTheme get _textTheme => TextTheme(
    displayLarge: GoogleFonts.playfairDisplay(
      fontSize: 57, fontWeight: FontWeight.w700, color: primary, height: 1.1,
    ),
    displayMedium: GoogleFonts.playfairDisplay(
      fontSize: 45, fontWeight: FontWeight.w600, color: primary, height: 1.15,
    ),
    displaySmall: GoogleFonts.playfairDisplay(
      fontSize: 36, fontWeight: FontWeight.w600, color: primary, height: 1.2,
    ),
    headlineLarge: GoogleFonts.playfairDisplay(
      fontSize: 32, fontWeight: FontWeight.w600, color: primary,
    ),
    headlineMedium: GoogleFonts.playfairDisplay(
      fontSize: 28, fontWeight: FontWeight.w600, color: primary,
    ),
    headlineSmall: GoogleFonts.playfairDisplay(
      fontSize: 24, fontWeight: FontWeight.w600, color: primary,
    ),
    titleLarge: GoogleFonts.dmSans(
      fontSize: 22, fontWeight: FontWeight.w600, color: primary,
    ),
    titleMedium: GoogleFonts.dmSans(
      fontSize: 16, fontWeight: FontWeight.w600, color: primary,
    ),
    titleSmall: GoogleFonts.dmSans(
      fontSize: 14, fontWeight: FontWeight.w600, color: primary,
    ),
    bodyLarge: GoogleFonts.dmSans(
      fontSize: 16, fontWeight: FontWeight.w400, color: primary,
    ),
    bodyMedium: GoogleFonts.dmSans(
      fontSize: 14, fontWeight: FontWeight.w400, color: primary,
    ),
    bodySmall: GoogleFonts.dmSans(
      fontSize: 12, fontWeight: FontWeight.w400, color: textSecondary,
    ),
    labelLarge: GoogleFonts.dmSans(
      fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.5,
    ),
    labelMedium: GoogleFonts.dmSans(
      fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.3,
    ),
    labelSmall: GoogleFonts.dmSans(
      fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 0.5,
    ),
  );

  // ─── Light Theme ─────────────────────────────────────────────────────────
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: primary,
      secondary: accent,
      surface: surface,
      background: background,
      onPrimary: onPrimary,
      onBackground: onBackground,
      onSurface: onBackground,
      error: error,
    ),
    scaffoldBackgroundColor: background,
    textTheme: _textTheme,
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: background,
      foregroundColor: primary,
      centerTitle: false,
      titleTextStyle: GoogleFonts.playfairDisplay(
        fontSize: 22, fontWeight: FontWeight.w700, color: primary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w600),
        elevation: 0,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: const BorderSide(color: primary, width: 1.5),
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: accent, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      labelStyle: GoogleFonts.dmSans(color: textSecondary),
      hintStyle: GoogleFonts.dmSans(color: textSecondary),
    ),
    cardTheme: CardTheme(
      elevation: 0,
      color: surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: surfaceVariant,
      selectedColor: primary,
      labelStyle: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    dividerTheme: const DividerThemeData(color: divider, thickness: 1),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );
}

// ─── Extension untuk BoxShadow ───────────────────────────────────────────────
extension AppShadows on BoxDecoration {
  static List<BoxShadow> get soft => [
    BoxShadow(
      color: AppTheme.primary.withOpacity(0.06),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get medium => [
    BoxShadow(
      color: AppTheme.primary.withOpacity(0.12),
      blurRadius: 30,
      offset: const Offset(0, 12),
    ),
  ];

  static List<BoxShadow> get card => [
    BoxShadow(
      color: AppTheme.primary.withOpacity(0.08),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: Colors.white,
      blurRadius: 0,
      offset: const Offset(0, 0),
      spreadRadius: 0,
    ),
  ];
}