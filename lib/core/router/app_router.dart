import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_movies.dart';
import '../../features/auth/login_screen.dart';
import '../../features/error/not_found_screen.dart';
import '../../features/explore/explore_screen.dart';
import '../../features/feed/feed_screen.dart';
import '../../features/movie_detail/movie_detail_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../widgets/adaptive_shell.dart';
import '../state/app_state.dart';
import 'app_routes.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// Mapa declarativo de rutas con `go_router` usando las constantes de `AppRoutes`
/// y escuchando el `AppState` (Provider) para proteger rutas privadas.
GoRouter createAppRouter(AppState appState) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.feed,
    refreshListenable: appState,
    redirect: (context, state) {
      final isLoggedIn = appState.isLoggedIn;
      final goingToProfile = state.matchedLocation == AppRoutes.profile;
      final goingToLogin = state.matchedLocation == AppRoutes.login;

      if (!isLoggedIn && goingToProfile) {
        return '${AppRoutes.login}?from=profile';
      }
      if (isLoggedIn && goingToLogin) {
        return AppRoutes.feed;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          final from = state.uri.queryParameters['from'];
          return LoginScreen(
            redirectMessage: from == 'profile'
                ? 'Inicia sesión para acceder a tu Perfil (${AppRoutes.profile} está protegido por redirect).'
                : null,
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveShell(
            selectedIndex: navigationShell.currentIndex,
            onSelectTab: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            currentRoute: state.uri.toString(),
            child: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.feed,
                builder: (context, state) => const FeedScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                builder: (context, state) => const ExploreScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.movieDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id'];
          final movie = findMovieById(id);
          if (movie == null) {
            return NotFoundScreen(attemptedRoute: state.uri.toString());
          }
          return MovieDetailScreen(movie: movie);
        },
      ),
    ],
    errorBuilder: (context, state) {
      return NotFoundScreen(attemptedRoute: state.uri.toString());
    },
  );
}
