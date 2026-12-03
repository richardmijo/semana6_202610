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

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

/// ============================================================================
/// BLOQUE C: Mapa de rutas declarativo con `go_router` (PASOS 5 y 6)
/// ============================================================================
/// Reutilizamos las MISMAS constantes de `AppRoutes` y conectamos `AppState`
/// (Provider) para proteger rutas privadas con `redirect`.
GoRouter createAppRouter(AppState appState) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.feed,

    // TODO PASO 5A (Guard de rutas conectado con Provider):
    // 1) Agrega `refreshListenable: appState,`
    // 2) Agrega `redirect: (context, state) { ... }` para que si
    //    `!appState.isLoggedIn && state.matchedLocation == AppRoutes.profile`
    //    devuelva `'${AppRoutes.login}?from=profile'`.

    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => LoginScreen(
          redirectMessage: state.uri.queryParameters['from'] == 'profile'
              ? 'Inicia sesión para entrar a tu Perfil.'
              : null,
        ),
      ),

      // TODO PASO 6A (Pestañas persistentes con StatefulShellRoute):
      // Reemplaza este `GoRoute(path: AppRoutes.feed, ...)` por un
      // `StatefulShellRoute.indexedStack` usando `AdaptiveShell` y 3 ramas:
      // `AppRoutes.feed`, `AppRoutes.explore` y `AppRoutes.profile`.
      GoRoute(
        path: AppRoutes.feed,
        builder: (context, state) => const MainNavigationShell(),
      ),

      // TODO PASO 5B (Ruta dinámica con parámetro :id):
      // Agrega `GoRoute(path: AppRoutes.movieDetail, parentNavigatorKey: _rootNavigatorKey, ...)`
      // leyendo `final id = state.pathParameters['id'];` y buscando con `findMovieById(id)`.
      // Si es null, devuelve `NotFoundScreen(attemptedRoute: state.uri.toString())`.
    ],

    // TODO PASO 5C (Pantalla 404):
    // Agrega `errorBuilder: (context, state) => NotFoundScreen(attemptedRoute: state.uri.toString()),`
  );
}

// Referencias listas para ensamblar en los PASOS 5 y 6:
// ignore: unused_element
final _legoReferences = [
  findMovieById,
  NotFoundScreen,
  ExploreScreen,
  FeedScreen,
  MovieDetailScreen,
  ProfileScreen,
  AdaptiveShell,
];
