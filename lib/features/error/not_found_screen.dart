import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, required this.attemptedRoute});

  final String attemptedRoute;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.theaters_rounded,
                      size: 52,
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Escena 404 no encontrada',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No existe ninguna ruta para "$attemptedRoute" en el mapa de go_router.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () {
                      final router = GoRouter.maybeOf(context);
                      if (router != null) {
                        router.go(AppRoutes.feed);
                      } else {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.feed,
                          (_) => false,
                        );
                      }
                    },
                    icon: const Icon(Icons.home_rounded),
                    label: const Text('Volver al Feed de TokTik'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
