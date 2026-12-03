import 'package:flutter/material.dart';

import '../../data/mock_movies.dart';
import '../../features/auth/login_screen.dart';
import '../../features/error/not_found_screen.dart';
import '../../features/explore/explore_screen.dart';
import '../../features/movie_detail/movie_detail_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../widgets/adaptive_shell.dart';
import 'app_routes.dart';

/// Archivo de rutas nombradas para **Navigator 1.0** (`onGenerateRoute`).
/// Aquí centralizamos qué pantalla abre cada constante de `AppRoutes`.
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

      // TODO PASO 3A (Navigator 1.0 - ruta con argumentos):
      // Agrega el `case AppRoutes.movieDetail:` leyendo `final movie = settings.arguments;`
      // Si `movie is Movie`, retorna:
      //   MaterialPageRoute<int>(
      //     settings: settings,
      //     builder: (_) => MovieDetailScreen(movie: movie),
      //   );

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

// Referencias para evitar avisos antes de completar el PASO 3A:
// ignore: unused_element
const _legoReferences = [Movie, MovieDetailScreen];
