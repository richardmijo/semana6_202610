import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/app_state.dart';
import '../../data/mock_movies.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, this.redirectMessage});

  final String? redirectMessage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            mockMovies.first.posterAsset,
            fit: BoxFit.cover,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.42, 0.85, 1.0],
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.black.withValues(alpha: 0.58),
                  Colors.black.withValues(alpha: 0.94),
                  Colors.black,
                ],
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.play_arrow_rounded,
                              size: 26,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'TokTik',
                            style: textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.6,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Las mejores escenas del cine en formato vertical.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                      if (redirectMessage != null) ...[
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.lock_outline_rounded,
                                size: 18,
                                color: colorScheme.onErrorContainer,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  redirectMessage!,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onErrorContainer,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      FilledButton(
                        onPressed: () {
                          context.read<AppState>().setLoggedIn(true);
                          // ❌ BUG INTENCIONAL (PASO 4A - Navigator 1.0):
                          // Usa pushNamed: al entrar al Feed y presionar "Atrás"
                          // ¡regresa al Login!
                          //
                          // TODO PASO 4A (Navigator 1.0):
                          // Cambia `Navigator.pushNamed` por `Navigator.pushReplacementNamed`.
                          //
                          // TODO PASO 6B (go_router):
                          // Reemplázalo por `context.go(AppRoutes.feed)`.
                          Navigator.pushNamed(context, AppRoutes.feed);
                        },
                        child: const Text(
                          'Continuar a TokTik',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.30),
                          ),
                        ),
                        onPressed: () {
                          context.read<AppState>().setLoggedIn(false);
                          // TODO PASO 6B (go_router):
                          // Reemplaza por `context.go(AppRoutes.feed)` para probar el guard.
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.feed,
                          );
                        },
                        child: const Text('Explorar como invitado'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
