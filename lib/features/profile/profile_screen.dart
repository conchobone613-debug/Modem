import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/ascii_frame.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        Text('[ USER PROFILE: HYPER_LINK_99 ]',
            style: AppTextStyles.headline),
        const SizedBox(height: 8),
        AsciiFrame(
          title: 'AVATAR_MODULE',
          backgroundColor: AppColors.surfaceLow,
          child: Center(
            child: Text('[LEVEL 9 ADMIN]',
                style: AppTextStyles.body.copyWith(
                    color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 10),
        Text('NAME_DMS:', style: AppTextStyles.label),
        const SizedBox(height: 4),
        ..._fields.map((f) => _kv(f.$1, f.$2)),
        const SizedBox(height: 10),
        Text('STATUS_MESSAGE:', style: AppTextStyles.label),
        Text('["KEEP THE DATA FLOWING. MINIMIZE PACKET LOSS."]',
            style: AppTextStyles.body
                .copyWith(color: AppColors.tertiary)),
        const SizedBox(height: 12),
        Text('[*] RECENT_NODE_LOGS', style: AppTextStyles.headline),
        const SizedBox(height: 4),
        Row(
          children: [
            SizedBox(
                width: 100,
                child: Text('DATETIME', style: AppTextStyles.label)),
            Expanded(
                child: Text('NODE_ID', style: AppTextStyles.label)),
            SizedBox(
                width: 80,
                child: Text('STATUS', style: AppTextStyles.label)),
            SizedBox(
                width: 30,
                child: Text('P',
                    style: AppTextStyles.label, textAlign: TextAlign.right)),
          ],
        ),
        ..._logs.map(_logRow),
        const SizedBox(height: 12),
        Text('[COMMAND_MENU]', style: AppTextStyles.headline),
        const SizedBox(height: 4),
        _menu(1, 'EDIT_PROFILE_INFO'),
        _menu(2, 'VIEW_TRANSACTION_HISTORY'),
        _menu(3, 'MODC_ARCHIVE_SETTINGS'),
        const SizedBox(height: 12),
        AsciiFrame(
          title: 'SYSTEM_ALERTS',
          backgroundColor: AppColors.surfaceLow,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('[!] PASSWORD EXPIRING IN 3 DAYS.',
                  style: AppTextStyles.body
                      .copyWith(color: AppColors.tertiary)),
              Text('[!] NEW PRIVATE MESSAGE FROM [ROOT_ADMIN]',
                  style: AppTextStyles.body
                      .copyWith(color: AppColors.tertiary)),
              Text('[>] SYSTEM MAINTENANCE SCHEDULED FOR 24:00.',
                  style:
                      AppTextStyles.body.copyWith(color: AppColors.cyan)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _kv(String k, String v) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text('> $k',
                style: AppTextStyles.body.copyWith(color: AppColors.cyan)),
          ),
          Text('> ',
              style: AppTextStyles.body.copyWith(color: AppColors.cyan)),
          Expanded(child: Text(v, style: AppTextStyles.body)),
        ],
      ),
    );
  }

  Widget _logRow((String, String, String, String) log) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(log.$1, style: AppTextStyles.label)),
          Expanded(
              child: Text(log.$2,
                  style: AppTextStyles.label
                      .copyWith(color: AppColors.primary))),
          SizedBox(
              width: 80,
              child: Text(log.$3,
                  style: AppTextStyles.label
                      .copyWith(color: AppColors.cyan))),
          SizedBox(
              width: 30,
              child: Text(log.$4,
                  style: AppTextStyles.label, textAlign: TextAlign.right)),
        ],
      ),
    );
  }

  Widget _menu(int n, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        children: [
          Text('[$n]',
              style: AppTextStyles.body
                  .copyWith(color: AppColors.primary)),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.body),
        ],
      ),
    );
  }
}

const _fields = <(String, String)>[
  ('USER_ID', 'HYPER_LINK_99'),
  ('ACCESS_LEVEL', 'LEVEL 9 [MASTER]'),
  ('REP_POINTS', '14,095 pts'),
  ('JOIN_DATE', '1990-05-14'),
  ('CREDIT_LIMIT', 'UNLIMITED'),
];

const _logs = <(String, String, String, String)>[
  ('2025.05.24', 'MODEL_CONTROL_01', '[ACCESSED]', '132'),
  ('2025.05.24', 'CHAT_NODE_07', '[ACCESSED]', '54'),
  ('2025.05.23', 'BOARD_COMP', '[POSTED]', '12'),
  ('2025.05.23', 'ARCHIVE_FS', '[READ]', '08'),
];
