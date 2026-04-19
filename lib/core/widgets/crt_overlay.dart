import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Whole-viewport CRT scanline overlay.
///
/// Drawn at 2px intervals at ~4% opacity. Wrapped in [RepaintBoundary] +
/// [IgnorePointer] so it never blocks input nor invalidates ancestor layers.
class CrtOverlay extends StatelessWidget {
  const CrtOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _ScanlinePainter(),
        ),
      ),
    );
  }
}

class _ScanlinePainter extends CustomPainter {
  static final _paint = Paint()
    ..color = AppColors.onSurface.withValues(alpha: 0.04)
    ..strokeWidth = 1;

  @override
  void paint(Canvas canvas, Size size) {
    for (double y = 0; y < size.height; y += 2) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), _paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
