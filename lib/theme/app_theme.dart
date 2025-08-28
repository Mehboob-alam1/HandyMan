import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_typography.dart';

ThemeData createTheme() {
  const bg = Color(0xFFDADADA); // requested background
  const ink = Color(0xFF2B2B2B);
  const accent = Color(0xFF6C677A); // desaturated purple-grey used in icons
  final textTheme = GoogleFonts.poppinsTextTheme();
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: accent, brightness: Brightness.light),
    scaffoldBackgroundColor: bg,
    textTheme: AppTypography.robotoTextTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: bg,
      foregroundColor: ink,
      elevation: 0,
      centerTitle: true,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFFBF9FF),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      labelStyle: TextStyle(color: accent),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFFF1F0F5),
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      elevation: 0,
    ),
  );
}

/// Common helper widgets for placeholders
class Logo extends StatelessWidget {
  const Logo({super.key, this.size = 64});
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: Colors.black12, borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: const Text('LOGO', style: TextStyle(fontWeight: FontWeight.w700)),
    );
  }
}

class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({super.key, this.height = 160, this.borderRadius = 28});
  final double height;
  final double borderRadius;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      alignment: Alignment.center,
      child: const Text('IMAGE', style: TextStyle(color: Colors.white)),
    );
  }
}

class IconPill extends StatelessWidget {
  const IconPill({super.key, required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF6C677A);
    return Container(
      width: 100, height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,2))],
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 32, color: accent),
    );
  }
}