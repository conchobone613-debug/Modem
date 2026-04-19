import 'dart:async';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/ascii_frame.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _typingDone = false;
  bool _cursorOn = true;
  Timer? _cursorTimer;
  Timer? _navTimer;

  static const _logLines = [
    '[ 12:01 ] ATZ',
    '[ 12:01 ] OK',
    '[ 12:02 ] INITIALIZING SYSTEM...',
    '[ 12:02 ] CHECKING HARDWARE INTERFACE...',
    '[ 12:03 ] MODEM FOUND ON COM3 (IRQ4)',
    '[ 12:04 ] ATDT 02-345-6789',
    '[ 12:15 ] DIALING...',
  ];

  @override
  void initState() {
    super.initState();
    _cursorTimer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (mounted) setState(() => _cursorOn = !_cursorOn);
    });
  }

  @override
  void dispose() {
    _cursorTimer?.cancel();
    _navTimer?.cancel();
    super.dispose();
  }

  void _onTypingFinished() {
    setState(() => _typingDone = true);
    _navTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) context.go('/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AsciiFrame(
                title: 'LOG',
                child: SizedBox(
                  height: 230,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DefaultTextStyle(
                          style: AppTextStyles.body,
                          child: AnimatedTextKit(
                            isRepeatingAnimation: false,
                            displayFullTextOnTap: true,
                            onFinished: _onTypingFinished,
                            animatedTexts: [
                              TypewriterAnimatedText(
                                _logLines.join('\n'),
                                speed: const Duration(milliseconds: 18),
                              ),
                            ],
                          ),
                        ),
                        if (_typingDone) ...[
                          const SizedBox(height: 6),
                          Text('>>> CARRIER DETECTED',
                              style: AppTextStyles.body.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold)),
                          Text('>>> CONNECTED 14400 BPS',
                              style: AppTextStyles.body.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              if (_typingDone)
                Container(
                  padding: const EdgeInsets.all(10),
                  color: AppColors.surfaceLow,
                  child: Row(
                    children: [
                      Container(width: 3, height: 36, color: AppColors.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'WELCOME TO THE VINTAGE ARCHIVE NETWORK',
                          style: AppTextStyles.body.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              const Spacer(),
              Text('ENTER PHONE NUMBER / COMMAND',
                  style: AppTextStyles.label),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text('CMD>',
                      style: AppTextStyles.body
                          .copyWith(color: AppColors.primary)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 6),
                      color: AppColors.surfaceLowest,
                      child: Text(
                        _cursorOn ? '_' : ' ',
                        style: AppTextStyles.body
                            .copyWith(color: AppColors.cyan),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => context.go('/home'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      color: AppColors.primary,
                      child: Text('DIAL [ENTER]',
                          style: AppTextStyles.body.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('STATUS: WAITING_FOR_INPUT',
                      style: AppTextStyles.label),
                  Text('MEMORY_PARITY: OK', style: AppTextStyles.label),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
