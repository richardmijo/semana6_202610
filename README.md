# TokTik — Starter Kit LEGO (Provider, Navigator 1.0 y go_router)

La base visual (Tema claro/oscuro, Contraste y Diseño Adaptable) ya está lista.
Hoy ensamblamos **solo 6 piezas LEGO** en orden:

## Cómo iniciar
```bash
flutter pub get
flutter run
```

## Los 6 Pasos LEGO de la clase

### Bloque A — `Provider` (estado compartido simple)
- **PASO 1 (`lib/widgets/adaptive_shell.dart`):** Mostrar el `Badge.count` de likes en la pestaña Perfil usando `context.watch<AppState>()`.
- **PASO 2 (`lib/widgets/toktik_reel_card.dart`):** Conectar el botón de Like con `context.read<AppState>().toggleLike(movie.id)` y ver cómo se actualiza Perfil en vivo.

### Bloque B — `Navigator 1.0` (con rutas en archivos separados)
- **PASO 3 (`lib/core/router/navigator_routes.dart`, `feed_screen.dart`, `movie_detail_screen.dart`):** Completar `AppRoutes.movieDetail` en `onGenerateRoute`, navegar con `await Navigator.pushNamed<int>(..., arguments: movie)` y devolver la calificación con `Navigator.pop(context, _selectedStars)`.
- **PASO 4 (`login_screen.dart` y `profile_screen.dart`):** Corregir el Login con `Navigator.pushReplacementNamed` y limpiar la pila al cerrar sesión con `Navigator.pushNamedAndRemoveUntil`.

### Bloque C — Ensamblar con `go_router`
- **PASO 5 (`lib/core/router/app_router.dart` y `lib/main.dart`):** Completar `redirect` (guard con `Provider`), ruta dinámica `/movie/:id`, `errorBuilder` (404) y cambiar a `MaterialApp.router`.
- **PASO 6 (`lib/core/router/app_router.dart` + botones):** Conectar `StatefulShellRoute.indexedStack` con `AdaptiveShell` y migrar botones a `context.go` / `context.push` usando `AppRoutes`.

## Archivos de rutas
- `lib/core/router/app_routes.dart`: constantes de rutas reutilizadas en toda la app.
- `lib/core/router/navigator_routes.dart`: mapa de rutas para Navigator 1.0 (`onGenerateRoute`).
- `lib/core/router/app_router.dart`: mapa declarativo para `go_router`.

## Guías para tu proyecto de fin de semestre y GTA S6
- [`PROMPT_AUDITORIA_PROYECTO.md`](PROMPT_AUDITORIA_PROYECTO.md): Prompt de Auditoría Técnica (Tema, Adaptable, `Provider`, `go_router` y Arquitectura Limpia) + comandos de radiografía en terminal.
- [`GUIA_PROMPTS_IA.md`](GUIA_PROMPTS_IA.md): Prompts recomendados y checklist de entrega antes de hacer commit.
