/// Archivo único con todas las rutas de TokTik.
/// Lo reutilizamos tanto en Navigator 1.0 (`navigator_routes.dart`)
/// como en `go_router` (`app_router.dart`) para evitar escribir strings sueltos.
class AppRoutes {
  const AppRoutes._();

  static const String login = '/login';
  static const String feed = '/feed';
  static const String explore = '/explore';
  static const String profile = '/profile';

  /// Patrón con parámetro dinámico para `go_router` (y nombre de ruta en Navigator 1.0).
  static const String movieDetail = '/movie/:id';

  /// Construye la URL concreta de una película, ej: `/movie/dune-2`.
  static String movieDetailPath(String id) => '/movie/$id';
}
