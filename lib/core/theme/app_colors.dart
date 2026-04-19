import 'package:flutter/material.dart';

class AppColors {
  // Background layers (depth via tonal layering)
  static const background        = Color(0xFF000055); // deep navy — infinite canvas
  static const surfaceLowest     = Color(0xFF000046); // darkest container
  static const surfaceLow        = Color(0xFF00006E); // base card background
  static const surface           = Color(0xFF000055);
  static const surfaceHigh       = Color(0xFF0F1387); // emphasis container
  static const surfaceBright     = Color(0xFF232995); // active state background

  // Core
  static const primary           = Color(0xFFCDCD00); // electric yellow
  static const secondary         = Color(0xFFFFFFFF); // pure white — body text
  static const tertiary          = Color(0xFFFFABF3); // nostalgic magenta
  static const cyan              = Color(0xFF00FFFF); // online / connection accent

  // Text & outlines
  static const onSurface         = Color(0xFFE0E0FF);
  static const onSurfaceVariant  = Color(0xFFC6C5D5);
  static const outline           = Color(0xFF908F9E);
  static const outlineVariant    = Color(0xFF464653);
}
