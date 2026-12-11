import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/backup/presentation/pages/backup/page/backup_screen.dart';
import '../features/game/presentation/pages/game_detail/page/game_detail_screen.dart';
import '../features/game/presentation/pages/game_form/page/game_form_screen.dart';
import '../features/navigation/presentation/page/navbar_screen.dart';
import '../features/splash/presentation/pages/splash_screen.dart';
import '../features/steam/presentation/pages/steam/page/steam_screen.dart';

class Routes {
  static const String splash = 'splash';
  static const String navbar = 'navbar';
  static const String gameDetail = 'game_detail';
  static const String gameForm = 'game_form';
  static const String steam = 'steam_import';
  static const String backup = 'backup_cloud';

  static const String splashPath = '/splash';
  static const String navbarPath = '/navbar';
  static const String gameDetailPath = '/game/:id';
  static const String gameFormPath = '/game-form';
  static const String steamPath = '/steam';
  static const String backupPath = '/backup';

  static String gameDetailLocation(int id) => '/game/$id';

  static String gameFormLocation({int? editId}) =>
      editId == null ? gameFormPath : '$gameFormPath?id=$editId';
}

class AppRouter {
  static final GoRouter _router = GoRouter(
    initialLocation: Routes.splashPath,
    routes: [
      GoRoute(
        name: Routes.splash,
        path: Routes.splashPath,
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: SplashScreen());
        },
      ),
      GoRoute(
        name: Routes.navbar,
        path: Routes.navbarPath,
        pageBuilder: (context, state) {
          final index = state.extra as int? ?? 0;
          return NoTransitionPage(child: NavbarScreen(index: index));
        },
      ),
      GoRoute(
        name: Routes.gameDetail,
        path: Routes.gameDetailPath,
        pageBuilder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          if (id == null) {
            return const NoTransitionPage(child: _InvalidRoute());
          }
          return NoTransitionPage(child: GameDetailScreen(id: id));
        },
      ),
      GoRoute(
        name: Routes.gameForm,
        path: Routes.gameFormPath,
        pageBuilder: (context, state) {
          final id = int.tryParse(state.uri.queryParameters['id'] ?? '');
          return NoTransitionPage(child: GameFormScreen(id: id));
        },
      ),
      GoRoute(
        name: Routes.steam,
        path: Routes.steamPath,
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: SteamScreen());
        },
      ),
      GoRoute(
        name: Routes.backup,
        path: Routes.backupPath,
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: BackupScreen());
        },
      ),
    ],
    errorBuilder: (context, state) => const _InvalidRoute(),
  );

  GoRouter get router => _router;
}

class _InvalidRoute extends StatelessWidget {
  const _InvalidRoute();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Halaman tidak ditemukan'),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.go(Routes.navbarPath),
              child: const Text('Kembali ke beranda'),
            ),
          ],
        ),
      ),
    );
  }
}
