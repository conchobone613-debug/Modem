import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/ascii_frame.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        Text('[[ 일반 대화방 ]]',
            style: AppTextStyles.headline),
        const SizedBox(height: 6),
        ..._general.asMap().entries.map((e) => _GeneralRoom(
              index: e.key + 1,
              name: e.value.$1,
              cur: e.value.$2,
              max: e.value.$3,
              isNew: e.value.$4,
            )),
        const SizedBox(height: 14),
        Text('[[ 전문 대화방 ]]',
            style: AppTextStyles.headline),
        const SizedBox(height: 6),
        ..._pro.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _ProRoomCard(room: p),
            )),
        const SizedBox(height: 8),
        Container(
          color: AppColors.surfaceLowest,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              Text('COMMAND [GO] >>',
                  style: AppTextStyles.body
                      .copyWith(color: AppColors.primary)),
              const SizedBox(width: 6),
              Expanded(
                child: Text('Enter room number..._',
                    style: AppTextStyles.body
                        .copyWith(color: AppColors.onSurfaceVariant)),
              ),
              Text('< ^ v >',
                  style: AppTextStyles.label
                      .copyWith(color: AppColors.primary)),
            ],
          ),
        ),
      ],
    );
  }
}

const _general = <(String, int, int, bool)>[
  ('대학생 모여라', 42, 50, false),
  ('직장인 고민상담소', 18, 30, false),
  ('94학번 삼일생 방', 58, 50, true),
  ('밤샘 코딩방', 12, 30, false),
];

class _GeneralRoom extends StatelessWidget {
  final int index;
  final String name;
  final int cur;
  final int max;
  final bool isNew;
  const _GeneralRoom({
    required this.index,
    required this.name,
    required this.cur,
    required this.max,
    required this.isNew,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text('$index.',
              style: AppTextStyles.body
                  .copyWith(color: AppColors.primary)),
          const SizedBox(width: 6),
          Expanded(child: Text(name, style: AppTextStyles.body)),
          Text('[$cur/$max]',
              style: AppTextStyles.body
                  .copyWith(color: AppColors.onSurfaceVariant)),
          if (isNew) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              color: AppColors.tertiary,
              child: Text('NEW',
                  style: AppTextStyles.label.copyWith(
                      color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }
}

class _ProRoom {
  final int index;
  final String title;
  final String fam;
  final String desc;
  final String tag;
  final int pop;
  final int popMax;
  const _ProRoom({
    required this.index,
    required this.title,
    required this.fam,
    required this.desc,
    required this.tag,
    required this.pop,
    required this.popMax,
  });
}

const _pro = <_ProRoom>[
  _ProRoom(
    index: 9,
    title: 'PC-통신 정보 교류',
    fam: 'AZMAR_E',
    desc: '새로운 모뎀 드라이버와 AT 명령어를 함께 정리합니다.',
    tag: 'TECHNICAL',
    pop: 24,
    popMax: 30,
  ),
  _ProRoom(
    index: 10,
    title: '레트로 게임 아카이브',
    fam: 'BBS_KEEPER',
    desc: '도스 시절 게임을 추억하고 ROM을 공유합니다.',
    tag: 'CULTURE',
    pop: 17,
    popMax: 30,
  ),
];

class _ProRoomCard extends StatelessWidget {
  final _ProRoom room;
  const _ProRoomCard({required this.room});

  @override
  Widget build(BuildContext context) {
    return AsciiFrame(
      backgroundColor: AppColors.surfaceLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('[${room.index}]',
                  style: AppTextStyles.body
                      .copyWith(color: AppColors.primary)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(room.title,
                    style: AppTextStyles.body
                        .copyWith(fontWeight: FontWeight.bold)),
              ),
              Text('FAM: ${room.fam}', style: AppTextStyles.label),
            ],
          ),
          const SizedBox(height: 4),
          Text(room.desc, style: AppTextStyles.bodyDim),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('[${room.tag}]',
                  style: AppTextStyles.label
                      .copyWith(color: AppColors.tertiary)),
              Text('POP: ${room.pop}/${room.popMax}',
                  style: AppTextStyles.label),
            ],
          ),
        ],
      ),
    );
  }
}
