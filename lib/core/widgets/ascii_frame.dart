import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// A container framed in pure ASCII characters.
///
///   +-------------------------------+
///   | [ SECTION_TITLE ]             |
///   | content here...               |
///   +-------------------------------+
///
/// No [BoxDecoration.border] is used — the corners (`+`), horizontals (`-`)
/// and verticals (`|`) are rendered as text per the MODEM no-border rule.
class AsciiFrame extends StatelessWidget {
  final String? title;
  final Widget child;
  final Color color;
  final Color titleColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry contentPadding;

  const AsciiFrame({
    super.key,
    this.title,
    required this.child,
    this.color = AppColors.outlineVariant,
    this.titleColor = AppColors.primary,
    this.backgroundColor,
    this.contentPadding = const EdgeInsets.fromLTRB(10, 6, 10, 8),
  });

  TextStyle get _frameStyle => AppTextStyles.body.copyWith(
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  Widget _horizontalRule() {
    return LayoutBuilder(builder: (ctx, constraints) {
      // Approximate char width for the body font.
      const charWidth = 8.0;
      final cols = (constraints.maxWidth / charWidth).floor().clamp(8, 200);
      final dashes = '-' * (cols - 2);
      return Text('+$dashes+', style: _frameStyle, maxLines: 1, overflow: TextOverflow.clip);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _horizontalRule(),
          if (title != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              child: Row(
                children: [
                  Text('| ', style: _frameStyle),
                  Flexible(
                    child: Text(
                      '[ $title ]',
                      style: AppTextStyles.headline.copyWith(color: titleColor),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          Padding(padding: contentPadding, child: child),
          _horizontalRule(),
        ],
      ),
    );
  }
}
