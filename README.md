# TokTik — Starter Kit (Semana 6)

Proyecto base estilo **LEGO** para ensamblar en clase sin perder tiempo copiando pantallas.
La UI y los datos ya están listos: tu misión es completar los **`// TODO: PASO 1` al `PASO 14`** en orden.

## Cómo iniciar
```bash
flutter pub get
flutter run
```

## Mapa de pasos en clase

### Lunes (Tema, Diseño Adaptable y Navegación Básica)
- **PASO 1 (`lib/core/theme/app_theme.dart` y `lib/main.dart`):** `ThemeData` claro/oscuro con `ColorScheme.fromSeed`, `darkTheme` y `themeMode`.
- **PASO 2 (`lib/widgets/toktik_reel_card.dart`):** Arreglar la **"Tarjeta Rebelde"** (`ReelInfoCard`) cambiando colores quemados por roles de `ColorScheme`.
- **PASO 3 (`lib/features/profile/profile_screen.dart`):** Conectar el selector de color semilla y analizar los pares de contraste.
- **PASO 4 (`lib/core/responsive/screen_size.dart`):** Implementar las clases de tamaño `Compact / Medium / Expanded` con `MediaQuery.sizeOf`.
- **PASO 5 (`lib/features/explore/explore_screen.dart`):** Calcular columnas dinámicas con `LayoutBuilder`.
- **PASO 6 (`lib/widgets/adaptive_shell.dart` y `lib/features/feed/feed_screen.dart`):** Cambiar a `NavigationRail` y vista dividida al girar el teléfono/tablet.
- **PASO 7 (`lib/features/feed/feed_screen.dart` y `movie_detail_screen.dart`):** Navegar con `Navigator.push` y volver con `Navigator.pop`.
- **PASO 8 (`feed_screen.dart` y `movie_detail_screen.dart`):** Devolver la calificación con `pop(result)` + `await` + `SnackBar`.
- **PASO 9 (`login_screen.dart` y `profile_screen.dart`):** Corregir el bug del Login con `pushReplacement` y limpiar la pila con `pushAndRemoveUntil`.

### Jueves (`go_router` y Auditoría con IA)
- **PASO 10 (`lib/core/router/app_router.dart` y `lib/main.dart`):** Migrar a `MaterialApp.router`.
- **PASO 11 (`login_screen.dart`, `feed_screen.dart`, `explore_screen.dart`, `movie_detail_screen.dart`):** Diferencia entre `context.go` y `context.push`.
- **PASO 12 (`lib/core/router/app_router.dart`):** Ruta dinámica `/movie/:id` (`pathParameters`) + pantalla 404 (`errorBuilder`) con el Simulador de Links.
- **PASO 13 (`lib/core/router/app_router.dart`):** Guard `redirect` + `refreshListenable` para proteger `/profile`.
- **PASO 14 (`lib/core/router/app_router.dart`):** `StatefulShellRoute.indexedStack` conectado con `AdaptiveShell`.

## Guía para tu proyecto de fin de semestre
Revisa [`GUIA_PROMPTS_IA.md`](GUIA_PROMPTS_IA.md) para aprender qué pedirle a la IA y cómo auditar su código antes de entregar.
