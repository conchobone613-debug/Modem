import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class NavTab {
  final String glyph;
  final String label;
  final String index; // [1], [2] ...
  const NavTab({required this.glyph, required this.label, required this.index});
}

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const tabs = <NavTab>[
    NavTab(glyph: '/H\\', label: '홈', index: '1'),
    NavTab(glyph: '[:]', label: '채팅', index: '2'),
    NavTab(glyph: '[#]', label: '게시판', index: '3'),
    NavTab(glyph: '[?]', label: '정보', index: '4'),
  ];

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceLowest,
      padding: EdgeInsets.fromLTRB(
          6, 6, 6, MediaQuery.paddingOf(context).bottom + 6),
      child: Row(
        children: [
          for (int i = 0; i < tabs.length; i++)
            Expanded(child: _TabButton(
              tab: tabs[i],
              active: i == currentIndex,
              onTap: () => onTap(i),
            )),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final NavTab tab;
  final bool active;
  final VoidCallback onTap;

  const _TabButton({required this.tab, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bg = active ? AppColors.primary : AppColors.surfaceHigh;
    final fg = active ? Colors.black : AppColors.onSurfaceVariant;
    final indexColor = active ? Colors.black : AppColors.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        color: bg,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(tab.glyph,
                style: AppTextStyles.body.copyWith(
                    color: fg, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                      text: '[${tab.index}] ',
                      style: AppTextStyles.label.copyWith(
                          color: indexColor, fontWeight: FontWeight.bold)),
                  TextSpan(
                      text: tab.label,
                      style: AppTextStyles.label.copyWith(color: fg)),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
