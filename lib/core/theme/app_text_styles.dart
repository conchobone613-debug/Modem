import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle display = GoogleFonts.spaceGrotesk(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
    height: 1.1,
  );

  static TextStyle headline = GoogleFonts.spaceGrotesk(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    height: 1.2,
  );

  static TextStyle body = GoogleFonts.spaceGrotesk(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.secondary,
    height: 1.35,
  );

  static TextStyle bodyDim = GoogleFonts.spaceGrotesk(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.onSurfaceVariant,
    height: 1.35,
  );

  static TextStyle label = GoogleFonts.spaceGrotesk(
    fontSize: 11,
    fontWeight: FontWeight.normal,
    color: AppColors.onSurfaceVariant,
    height: 1.2,
    letterSpacing: 0.2,
  );

  static TextStyle accent = GoogleFonts.spaceGrotesk(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static TextStyle magenta = GoogleFonts.spaceGrotesk(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: AppColors.tertiary,
  );
}
