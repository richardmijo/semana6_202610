import 'package:flutter/material.dart';

import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'widgets/adaptive_shell.dart';

void main() {
  runApp(const TokTikApp());
}

class TokTikApp extends StatefulWidget {
  const TokTikApp({super.key});

  @override
  State<TokTikApp> createState() => _TokTikAppState();
}

class _TokTikAppState extends State<TokTikApp> {
  late final AppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = AppState();
    // TODO PASO 10 (Jueves - go_router):
    // Inicializa aquí `_router = createAppRouter(_appState);`
    // (importando `core/router/app_router.dart`).
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      appState: _appState,
      child: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) {
          // TODO PASO 10 (Jueves - go_router):
          // Cambia `MaterialApp` por `MaterialApp.router` y reemplaza `home`
          // por `routerConfig: _router`.
          return MaterialApp(
            title: 'TokTik • Cine',
            debugShowCheckedModeBanner: false,
            //3 elementos que se necesita definir para los temas claro y oscuro
            theme: AppTheme.light(_appState.seedColor),
            darkTheme:AppTheme.dark(_appState.seedColor),
            themeMode: _appState.themeMode,
            // TODO PASO 1C (Lunes - Modo Oscuro):
            // Descomenta / agrega estas 2 líneas después de completar AppTheme.dark:
            // darkTheme: AppTheme.dark(_appState.seedColor),
            // themeMode: _appState.themeMode,
            home: const MainNavigationShell(),
          );
        },
      ),
    );
  }
}
