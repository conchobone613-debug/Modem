import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Top status bar styled as a terminal header.
///
///   [SYS]  SYSTEM_STATUS: ONLINE    [PC-TONGSIN V1.0]
class TerminalHeader extends StatelessWidget implements PreferredSizeWidget {
  final String tag;
  final String status;
  final String version;

  const TerminalHeader({
    super.key,
    this.tag = 'SYS',
    this.status = 'SYSTEM_STATUS: ONLINE',
    this.version = 'PC-TONGSIN V1.0',
  });

  @override
  Size get preferredSize => const Size.fromHeight(36);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceLowest,
      padding: EdgeInsets.fromLTRB(
          10, MediaQuery.paddingOf(context).top + 6, 10, 6),
      child: Row(
        children: [
          Text('[$tag]',
              style: AppTextStyles.body.copyWith(
                  color: AppColors.primary, fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              status,
              style: AppTextStyles.body,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text('[$version]',
              style: AppTextStyles.body.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }
}
