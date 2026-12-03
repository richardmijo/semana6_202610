# TokTik — Cine en Reels (Flutter • Solución Completa)

Proyecto de **Programación Móvil (Semana 6)** completo y funcional con:
1. **`ThemeData`, Roles de Color (`ColorScheme`), Modo Oscuro y Contraste** (`lib/core/theme/app_theme.dart`)
2. **Diseño Adaptable (`MediaQuery.sizeOf`, `LayoutBuilder` y Clases de Tamaño `Compact / Medium / Expanded`)** (`lib/core/responsive/screen_size.dart`, `AdaptiveShell`, `FeedScreen`, `ExploreScreen`)
3. **Estado compartido con `Provider`** (`ChangeNotifierProvider`, `context.watch`, `context.read` y badge reactivo de likes)
4. **Rutas en archivos separados (`Navigator 1.0` y `go_router`)**:
   - `lib/core/router/app_routes.dart`: constantes de rutas reutilizables
   - `lib/core/router/navigator_routes.dart`: ejemplo de referencia con `Navigator 1.0` (`onGenerateRoute`)
   - `lib/core/router/app_router.dart`: configuración activa con `go_router` (`StatefulShellRoute`, `/movie/:id`, `redirect` con `Provider` y pantalla 404)

## Cómo ejecutar
```bash
flutter pub get
flutter run
```

## Guías para tu proyecto de fin de semestre y GTA S6
- [`PROMPT_AUDITORIA_PROYECTO.md`](PROMPT_AUDITORIA_PROYECTO.md): Prompt de Auditoría Técnica (Tema, Adaptable, `Provider`, `go_router` y Arquitectura Limpia) + comandos de radiografía en terminal.
- [`GUIA_PROMPTS_IA.md`](GUIA_PROMPTS_IA.md): Prompts recomendados y checklist de entrega antes de hacer commit.
