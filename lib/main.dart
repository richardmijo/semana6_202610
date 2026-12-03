import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/router/app_routes.dart';
import 'core/router/navigator_routes.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';

void main() {
  // PIEZA PROVIDER: ChangeNotifierProvider deja `AppState` disponible
  // para TODA la app (sin pasar argumentos pantalla por pantalla).
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const TokTikApp(),
    ),
  );
}

class TokTikApp extends StatefulWidget {
  const TokTikApp({super.key});

  @override
  State<TokTikApp> createState() => _TokTikAppState();
}

class _TokTikAppState extends State<TokTikApp> {
  // TODO PASO 5 (go_router):
  // 1) Importa `package:go_router/go_router.dart` y `core/router/app_router.dart`.
  // 2) Declara `late final GoRouter _router;` y en `initState()` inicialízalo con:
  //      _router = createAppRouter(context.read<AppState>());
  //    (y llama `_router.dispose()` en `dispose()`).

  @override
  Widget build(BuildContext context) {
    // Provider: `context.watch<AppState>()` escucha cambios del tema y redibuja.
    final appState = context.watch<AppState>();

    // TODO PASO 5B (go_router):
    // Reemplaza `MaterialApp(...)` por `MaterialApp.router(..., routerConfig: _router)`
    // quitando `initialRoute` y `onGenerateRoute`.
    return MaterialApp(
      title: 'TokTik • Cine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(appState.seedColor),
      darkTheme: AppTheme.dark(appState.seedColor),
      themeMode: appState.themeMode,
      // BLOQUE B (Navigator 1.0): las rutas viven en `navigator_routes.dart`
      initialRoute: AppRoutes.feed,
      onGenerateRoute: NavigatorRoutes.onGenerateRoute,
    );
  }
}
