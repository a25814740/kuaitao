import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand colors from HTML root variables
  static const Color bg1 = Color(0xFFFF922E);
  static const Color bg2 = Color(0xFFFF711F);
  static const Color bg3 = Color(0xFFF25714);

  static const Color surface = Color(0xFFFFF5E8); // rgba(255, 245, 232, 0.9)
  static const Color surface2 = Color(0xFFFFFAF3);
  static const Color surface3 = Color(0xFFFFF4E5);
  static const Color surface4 = Color(0xFFFFF8EE);

  static const Color white = Color(0xFFFFFDF8);
  static const Color text = Color(0xFF5C1D00);
  static const Color text2 = Color(0xFF7E360D);
  static const Color text3 = Color(0xFF9B4104);
  static const Color darkBrown = Color(0xFF4F1700);

  static const Color border = Color(0x2EBF5515); // rgba(191, 85, 21, 0.18)
  static const Color primaryOrange = Color(0xFFFF7A1A);
  static const Color orangeHighlight = Color(0xFFFF8B2E);
  static const Color orangeDeep = Color(0xFFF25714);
  static const Color onTimeGold = Color(0xFFFFD700);

  // Border Radius Constants
  static const double radiusXl = 34.0;
  static const double radiusLg = 28.0;
  static const double radiusMd = 22.0;
  static const double radiusSm = 18.0;

  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryOrange,
        primary: primaryOrange,
        secondary: orangeHighlight,
        surface: surface,
        onSurface: text,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.transparent, // Background handled by AppShell stack
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: GoogleFonts.notoSansTc(
          color: text,
          fontSize: 22,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
        iconTheme: const IconThemeData(color: text),
      ),
      textTheme: GoogleFonts.notoSansTcTextTheme(base.textTheme).copyWith(
        headlineLarge: GoogleFonts.notoSansTc(
          color: text,
          fontWeight: FontWeight.w900,
          fontSize: 32,
        ),
        headlineMedium: GoogleFonts.notoSansTc(
          color: text,
          fontWeight: FontWeight.w900,
          fontSize: 24,
        ),
        titleLarge: GoogleFonts.notoSansTc(
          color: text,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        bodyLarge: GoogleFonts.notoSansTc(
          color: text2,
          fontSize: 16,
        ),
        bodyMedium: GoogleFonts.notoSansTc(
          color: text3,
          fontSize: 14,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryOrange,
          foregroundColor: white,
          minimumSize: const Size.fromHeight(60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
            side: const BorderSide(color: orangeDeep, width: 2),
          ),
          elevation: 6,
          textStyle: GoogleFonts.notoSansTc(
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface2,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
          side: const BorderSide(color: border, width: 1.5),
        ),
      ),
    );
  }

  static ThemeData get darkTheme => lightTheme; // For simplicity in branding

  // HTML Page Background Gradient
  static BoxDecoration get pageBackground => const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [bg1, bg2, bg3],
          stops: [0.0, 0.38, 1.0],
        ),
      );

  // App Shell (Blur, Rounding, Border)
  static BoxDecoration get appShellDecoration => BoxDecoration(
        color: surface.withOpacity(0.9),
        borderRadius: BorderRadius.circular(radiusXl),
        border: Border.all(color: const Color(0x599C3000), width: 3), // rgba(156, 48, 0, 0.35)
        boxShadow: const [
          BoxShadow(
            color: Color(0x477A2300), // rgba(122, 35, 0, 0.28)
            offset: Offset(0, 18),
            blurRadius: 60,
          ),
        ],
      );

  static BoxDecoration get heroDecoration => BoxDecoration(
        color: orangeHighlight,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0x4DB64000), width: 3), // rgba(182, 64, 0, 0.3)
        boxShadow: const [
          BoxShadow(
            color: Color(0x339A3500), // rgba(154, 53, 0, 0.2)
            offset: Offset(0, 14),
            blurRadius: 40,
          ),
        ],
      );

  // Bento Tile Gradients
  static BoxDecoration bentoDecoration(String type) {
    List<Color> colors;
    switch (type) {
      case 'a': colors = [const Color(0xFFFFF0C8), const Color(0xFFFFCF7B)]; break;
      case 'b': colors = [const Color(0xFFFFE1B6), const Color(0xFFFFAD55)]; break;
      case 'c': colors = [const Color(0xFFFFD6C2), const Color(0xFFFF9154)]; break;
      case 'd': colors = [const Color(0xFFFFE3CF), const Color(0xFFFFB78F)]; break;
      default: colors = [surface4, surface4];
    }
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ),
      borderRadius: BorderRadius.circular(26),
      border: Border.all(color: border, width: 1),
    );
  }
}
