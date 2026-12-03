import 'package:flutter/material.dart';

import '../../data/mock_movies.dart';
import '../../features/auth/login_screen.dart';
import '../../features/error/not_found_screen.dart';
import '../../features/explore/explore_screen.dart';
import '../../features/feed/feed_screen.dart';
import '../../features/movie_detail/movie_detail_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../widgets/adaptive_shell.dart';
import 'app_routes.dart';

/// Archivo de rutas nombradas para **Navigator 1.0** (`onGenerateRoute`).
///
/// Sirve para comparar en clase cómo se centralizan rutas con Navigator 1.0
/// (`Navigator.pushNamed`, `pushReplacementNamed`, `pushNamedAndRemoveUntil`)
/// frente a la versión declarativa en `app_router.dart` con `go_router`.
class NavigatorRoutes {
  const NavigatorRoutes._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );

      case AppRoutes.feed:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MainNavigationShell(),
        );

      case AppRoutes.explore:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ExploreScreen(),
        );

      case AppRoutes.profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ProfileScreen(),
        );

      case AppRoutes.movieDetail:
        final movie = settings.arguments;
        if (movie is Movie) {
          return MaterialPageRoute<int>(
            settings: settings,
            builder: (_) => MovieDetailScreen(movie: movie),
          );
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => NotFoundScreen(
            attemptedRoute: settings.name ?? 'sin-argumento',
          ),
        );

      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => NotFoundScreen(
            attemptedRoute: settings.name ?? 'desconocida',
          ),
        );
    }
  }
}

// Referencia de apoyo para mantener claro el mapa de pantallas.
// ignore: unused_element
const _navigatorScreens = [FeedScreen];
