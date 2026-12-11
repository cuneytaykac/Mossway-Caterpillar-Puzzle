import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/complete/presentation/level_complete_screen.dart';
import '../../features/dev/presentation/dev_screen.dart';
import '../../features/game/presentation/game_screen.dart';
import '../../features/garden/presentation/garden_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/region/presentation/region_unlock_screen.dart';
import '../../features/settings/presentation/remove_ads_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.removeAds,
        builder: (context, state) => const RemoveAdsScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.garden,
        builder: (context, state) => const GardenScreen(),
      ),
      GoRoute(
        path: AppRoutes.dev,
        builder: (context, state) => const DevScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/region/:index',
        builder: (context, state) => RegionUnlockScreen(
          regionIndex: int.tryParse(state.pathParameters['index'] ?? '') ?? 1,
        ),
      ),
      GoRoute(
        path: '/level/:id',
        builder: (context, state) => GameScreen(levelId: _id(state)),
        routes: [
          GoRoute(
            path: 'complete',
            builder: (context, state) => LevelCompleteScreen(levelId: _id(state)),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

int _id(GoRouterState state) => int.tryParse(state.pathParameters['id'] ?? '') ?? 1;
