import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/widgets/crt_overlay.dart';
import 'router.dart';

void main() {
  runApp(const ProviderScope(child: ModemApp()));
}

class ModemApp extends StatelessWidget {
  const ModemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MODEM',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: appRouter,
      builder: (context, child) {
        return Stack(
          children: [
            child ?? const SizedBox.shrink(),
            const Positioned.fill(child: CrtOverlay()),
          ],
        );
      },
    );
  }
}
