import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/ascii_frame.dart';

class BoardCategoryScreen extends StatelessWidget {
  const BoardCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        Text('> SELECT_CATEGORY.EXE',
            style: AppTextStyles.body.copyWith(color: AppColors.primary)),
        const SizedBox(height: 4),
        Text(
          'WELCOME TO THE CENTRAL BULLETIN SYSTEM. PLEASE CHOOSE A CHANNEL.',
          style: AppTextStyles.bodyDim,
        ),
        const SizedBox(height: 10),
        ..._cats.map((c) => _CategoryRow(cat: c)),
        const SizedBox(height: 12),
        AsciiFrame(
          title: 'LOG_VIEWER',
          backgroundColor: AppColors.surfaceLowest,
          child: DefaultTextStyle(
            style: AppTextStyles.label,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('> 12:01:24  USER_3192 CONNECTED [NODE_07]'),
                Text('> 12:01:33  USER_8421 → BOARD [COMP]'),
                Text('> 12:01:41  USER_2204 POSTED ON [ARTS]'),
                Text('> 12:01:55  USER_7714 CONNECTED [NODE_02]'),
                Text('> 12:02:08  SYSTEM   PING OK'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Cat {
  final String tag;
  final String title;
  final String desc;
  final int users;
  final int posts;
  const _Cat(this.tag, this.title, this.desc, this.users, this.posts);
}

const _cats = <_Cat>[
  _Cat('COMP', '컴퓨터/IT', '하드웨어, 소프트웨어 및 최신 기술 트렌드 공유', 1294, 45020),
  _Cat('ARTS', '예술/문화', '음악, 영화, 미술 등 문화 전반에 대한 토론', 842, 28910),
  _Cat('GAME', '게임/오락', '레트로부터 최신작까지 게임 이야기', 1503, 51220),
  _Cat('LIFE', '생활/취미', '일상, 여행, 요리, DIY 등 잡담', 612, 14005),
];

class _CategoryRow extends StatelessWidget {
  final _Cat cat;
  const _CategoryRow({required this.cat});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('----- [ X ] ---->',
            style: AppTextStyles.label.copyWith(color: AppColors.outline)),
        const SizedBox(height: 4),
        Row(
          children: [
            Text('[${cat.tag}]',
                style: AppTextStyles.body.copyWith(
                    color: AppColors.primary, fontWeight: FontWeight.bold)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(cat.title, style: AppTextStyles.body),
            ),
          ],
        ),
        Text(cat.desc, style: AppTextStyles.bodyDim),
        const SizedBox(height: 2),
        Row(
          children: [
            Text('USR_ACTV: ${cat.users}',
                style: AppTextStyles.label
                    .copyWith(color: AppColors.cyan)),
            const SizedBox(width: 16),
            Text('POST_SUM: ${cat.posts}',
                style: AppTextStyles.label
                    .copyWith(color: AppColors.cyan)),
          ],
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
