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

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

/// ============================================================================
/// CLASE DEL JUEVES: Navegación Declarativa con go_router (PASOS 10 al 14)
/// ============================================================================
/// Todas las importaciones y pantallas ya están listas para ensamblar aquí.
GoRouter createAppRouter(AppState appState) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/feed',
    // TODO PASO 13:
    // 1) Agrega `refreshListenable: appState,`
    // 2) Agrega `redirect: (context, state) { ... }` para que si
    //    `!appState.isLoggedIn && state.matchedLocation == '/profile'`
    //    redirija a `'/login?from=profile'`.
    routes: [
      // TODO PASO 10:
      // Conecta las rutas básicas:
      // - '/login'   -> LoginScreen(...)
      // - '/feed'    -> FeedScreen()
      // - '/explore' -> ExploreScreen()
      // - '/profile' -> ProfileScreen()
      //
      // TODO PASO 14:
      // Envuelve '/feed', '/explore' y '/profile' dentro de un
      // `StatefulShellRoute.indexedStack` usando `AdaptiveShell` para mantener
      // el estado de cada pestaña y adaptar NavigationBar / NavigationRail.
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginScreen(
          redirectMessage: state.uri.queryParameters['from'] == 'profile'
              ? 'Inicia sesión para entrar a tu Perfil.'
              : null,
        ),
      ),
      GoRoute(
        path: '/feed',
        builder: (context, state) => const MainNavigationShell(),
      ),

      // TODO PASO 12:
      // Agrega la ruta dinámica '/movie/:id' leyendo `state.pathParameters['id']`
      // y buscando la película con `findMovieById(id)`.
      // Si es null, devuelve `NotFoundScreen(attemptedRoute: state.uri.toString())`.
    ],
    // TODO PASO 12B:
    // Agrega `errorBuilder: (context, state) => NotFoundScreen(...)`
    // y pruébalo con el botón de Link (arriba a la derecha).
  );
}

// Referencias para evitar avisos de imports sin usar antes del Jueves:
// ignore: unused_element
final _starterReferences = [
  findMovieById,
  NotFoundScreen,
  ExploreScreen,
  FeedScreen,
  MovieDetailScreen,
  ProfileScreen,
  AdaptiveShell,
];
