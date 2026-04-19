import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_shell.dart';
import 'features/board/board_category_screen.dart';
import 'features/chat/chat_list_screen.dart';
import 'features/home/home_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/splash/splash_screen.dart';

CustomTransitionPage<void> _fadePage(Widget child) {
  return CustomTransitionPage(
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (ctx, animation, secondary, c) =>
        FadeTransition(opacity: animation, child: c),
  );
}

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (ctx, state) => _fadePage(const SplashScreen()),
    ),
    ShellRoute(
      pageBuilder: (ctx, state, child) => _fadePage(AppShell(child: child)),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (ctx, state) => _fadePage(const HomeScreen()),
        ),
        GoRoute(
          path: '/chat',
          pageBuilder: (ctx, state) => _fadePage(const ChatListScreen()),
        ),
        GoRoute(
          path: '/board',
          pageBuilder: (ctx, state) => _fadePage(const BoardCategoryScreen()),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (ctx, state) => _fadePage(const ProfileScreen()),
        ),
      ],
    ),
  ],
);
