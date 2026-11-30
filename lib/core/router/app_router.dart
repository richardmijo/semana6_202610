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

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// Navegación declarativa centralizada con go_router.
GoRouter createAppRouter(AppState appState) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/feed',
    refreshListenable: appState,
    redirect: (context, state) {
      // Guard: /profile solo está disponible con sesión iniciada.
      if (!appState.isLoggedIn && state.matchedLocation == '/profile') {
        return '/login?from=profile';
      }
      return null;
    },
    errorBuilder: (context, state) =>
        NotFoundScreen(attemptedRoute: state.uri.toString()),
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginScreen(
          redirectMessage: state.uri.queryParameters['from'] == 'profile'
              ? 'Inicia sesión para entrar a tu Perfil.'
              : null,
        ),
      ),

      // Pestañas principales con estado independiente (scroll, PageView, etc.).
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveShell(
            selectedIndex: navigationShell.currentIndex,
            onSelectTab: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            currentRoute: state.uri.path,
            child: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/feed',
                builder: (context, state) => const FeedScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                builder: (context, state) => const ExploreScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Ruta dinámica de detalle. Se apila sobre el shell para poder volver
      // con context.pop() y devolver la calificación.
      GoRoute(
        path: '/movie/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'];
          final movie = findMovieById(id);
          if (movie == null) {
            return NotFoundScreen(attemptedRoute: state.uri.toString());
          }
          return MovieDetailScreen(key: ValueKey(movie.id), movie: movie);
        },
      ),
    ],
  );
}
