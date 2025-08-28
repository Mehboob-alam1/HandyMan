import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static TextTheme robotoTextTheme = GoogleFonts.robotoTextTheme().copyWith(
    headlineLarge: GoogleFonts.roboto(fontSize: 28, fontWeight: FontWeight.bold),
    headlineSmall: GoogleFonts.roboto(fontSize: 20, fontWeight: FontWeight.w600),
    titleMedium:   GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.w600),
    bodyLarge:     GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.normal, height: 1.5),
    bodyMedium:    GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.normal, height: 1.4),
    labelLarge:    GoogleFonts.roboto(fontSize: 12, fontWeight: FontWeight.w500),
  );
}
