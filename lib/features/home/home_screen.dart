import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/ascii_frame.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        AsciiFrame(
          title: 'K-ARCHIVE',
          child: Column(
            children: [
              Text('╔═══════════════════╗',
                  style: AppTextStyles.body
                      .copyWith(color: AppColors.primary)),
              Text('     K — ARCHIVE     ',
                  style: AppTextStyles.display),
              Text('╚═══════════════════╝',
                  style: AppTextStyles.body
                      .copyWith(color: AppColors.primary)),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AsciiFrame(
          title: '[SERVER] [SYSTEM_RESOURCES]',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _kv('CURRENT USERS:', '3,924/5,000'),
              _kv('SERVER LOAD:', 'LOW [3.4%]'),
              _kv('UPTIME:', '342:52:05'),
              const SizedBox(height: 6),
              _ProgressBar(percent: 0.96),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AsciiFrame(
          title: '[USER_PROFILE]',
          child: Row(
            children: [
              Text('(^_^)',
                  style: AppTextStyles.display
                      .copyWith(fontSize: 24, color: AppColors.cyan)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GUEST_USER', style: AppTextStyles.body),
                    Text('Level: Beginner', style: AppTextStyles.label),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                color: AppColors.primary,
                child: Text('[ LOGIN ]',
                    style: AppTextStyles.body.copyWith(
                        color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AsciiFrame(
          title: '공지사항 (NOTICE_BOARD)',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 36,
                    child: Text('NO#', style: AppTextStyles.label),
                  ),
                  Expanded(child: Text('SUBJECT', style: AppTextStyles.label)),
                  Text('DATE', style: AppTextStyles.label),
                ],
              ),
              const SizedBox(height: 4),
              ..._notices.asMap().entries.map((e) => _NoticeRow(
                    index: e.key + 1,
                    title: e.value.$1,
                    date: e.value.$2,
                  )),
              const SizedBox(height: 6),
              const _Pagination(currentPage: 1, totalPages: 4),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text('COMMAND_PROMPT:', style: AppTextStyles.label),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          color: AppColors.surfaceLowest,
          child: Text('Type command or number..._',
              style:
                  AppTextStyles.body.copyWith(color: AppColors.onSurfaceVariant)),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2.2,
          children: const [
            _GridButton(tag: 'M', label: 'MAIL', sub: 'E-MAIL'),
            _GridButton(tag: 'F', label: 'FILES', sub: 'ARCHIVE'),
            _GridButton(tag: 'G', label: 'USERS', sub: 'SOCIETY'),
            _GridButton(tag: 'S', label: 'SETUP', sub: 'CONFIG'),
          ],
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
              width: 130,
              child: Text(k, style: AppTextStyles.bodyDim)),
          Expanded(
            child: Text(v,
                style: AppTextStyles.body
                    .copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

const _notices = <(String, String)>[
  ('[공지] 시스템 점검 안내 — 06:00 ~ 08:00', '04-08'),
  ('[공지] V1.4 패치 노트', '04-07'),
  ('[일반] 신규 사용자 환영합니다', '04-06'),
  ('[일반] 채팅방 운영 규칙 안내', '04-05'),
];

class _NoticeRow extends StatelessWidget {
  final int index;
  final String title;
  final String date;
  const _NoticeRow({required this.index, required this.title, required this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text('[$index]',
                style: AppTextStyles.body
                    .copyWith(color: AppColors.primary)),
          ),
          Expanded(
            child: Text(title,
                style: AppTextStyles.body, overflow: TextOverflow.ellipsis),
          ),
          Text(date, style: AppTextStyles.label),
        ],
      ),
    );
  }
}

class _Pagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  const _Pagination({required this.currentPage, required this.totalPages});

  @override
  Widget build(BuildContext context) {
    Widget btn(String txt, {bool active = false}) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          color: active ? AppColors.primary : AppColors.surfaceLowest,
          child: Text(txt,
              style: AppTextStyles.body.copyWith(
                color: active ? Colors.black : AppColors.onSurfaceVariant,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              )),
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        btn('[<< PRV]'),
        for (int i = 1; i <= totalPages; i++)
          btn('[$i]', active: i == currentPage),
        btn('[NEXT >>]'),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double percent;
  const _ProgressBar({required this.percent});

  @override
  Widget build(BuildContext context) {
    const cells = 10;
    final filled = (percent * cells).round();
    final bar = '${'█' * filled}${'░' * (cells - filled)}';
    return Row(
      children: [
        Text('[', style: AppTextStyles.body),
        Text(bar,
            style: AppTextStyles.body.copyWith(color: AppColors.primary)),
        Text('] ', style: AppTextStyles.body),
        Text('${(percent * 100).round()}%',
            style: AppTextStyles.body.copyWith(color: AppColors.primary)),
      ],
    );
  }
}

class _GridButton extends StatelessWidget {
  final String tag;
  final String label;
  final String sub;
  const _GridButton({required this.tag, required this.label, required this.sub});

  @override
  Widget build(BuildContext context) {
    return AsciiFrame(
      backgroundColor: AppColors.surfaceLow,
      contentPadding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('[$tag]',
              style: AppTextStyles.body.copyWith(
                  color: AppColors.primary, fontWeight: FontWeight.bold)),
          Text('[$label]',
              style: AppTextStyles.body.copyWith(color: AppColors.primary)),
          Text(sub, style: AppTextStyles.label),
        ],
      ),
    );
  }
}
