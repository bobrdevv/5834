import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app_core/app_constants/app_routes.dart';
import '../app_core/models/dive_result.dart';
import '../screens/dive/dive_screen.dart';
import '../screens/lost_connection/lost_connection_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/tab_shell/game_cubit/game_cubit.dart';
import '../screens/loading/loading_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/tab_shell/tab_shell_screen.dart';
import '../screens/webview/webview_screen.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.loading,
  routes: [
    GoRoute(
      path: AppRoutes.loading,
      builder: (context, state) => const LoadingScreen(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => TabShellScreen(child: child),
      routes: [
        GoRoute(path: AppRoutes.explore,    builder: (context, state) => const SizedBox.shrink()),
        GoRoute(path: AppRoutes.map,        builder: (context, state) => const SizedBox.shrink()),
        GoRoute(path: AppRoutes.collection, builder: (context, state) => const SizedBox.shrink()),
        GoRoute(path: AppRoutes.upgrades,   builder: (context, state) => const SizedBox.shrink()),
        GoRoute(path: AppRoutes.journal,    builder: (context, state) => const SizedBox.shrink()),
      ],
    ),
    GoRoute(
      path: AppRoutes.dive,
      builder: (context, state) {
        final (result, gameCubit) = state.extra as (DiveResult, GameCubit);
        return DiveScreen(result: result, gameCubit: gameCubit);
      },
    ),
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) {
        final gameCubit = state.extra as GameCubit;
        return ProfileScreen(gameCubit: gameCubit);
      },
    ),
    GoRoute(
      path: AppRoutes.webview,
      builder: (context, state) {
        final (title, url) = state.extra as (String, String);
        return WebViewScreen(title: title, url: url);
      },
    ),
    GoRoute(
      path: AppRoutes.lostConnection,
      builder: (context, state) => const LostConnectionScreen(),
    ),
  ],
);
