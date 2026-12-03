import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';

void main() {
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
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    // context.read se usa una sola vez fuera de build() (sin escuchar cambios).
    _router = createAppRouter(context.read<AppState>());
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // context.watch escucha a AppState y redibuja MaterialApp cuando cambia
    // el modo oscuro o el color semilla.
    final appState = context.watch<AppState>();

    return MaterialApp.router(
      title: 'TokTik • Cine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(appState.seedColor),
      darkTheme: AppTheme.dark(appState.seedColor),
      themeMode: appState.themeMode,
      routerConfig: _router,
    );
  }
}
