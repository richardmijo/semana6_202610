import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Hoja educativa para probar Deep Links, parámetros :id, guards (redirect)
/// y pantalla 404 directamente en el celular o emulador.
/// Funciona automáticamente cuando conectes go_router (PASOS 10-13).
Future<void> showLinkSimulatorSheet(
  BuildContext context, {
  String? currentLocation,
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;
  final router = GoRouter.maybeOf(context);

  void navigateSimulated(BuildContext sheetContext, String route, {bool push = false}) {
    Navigator.pop(sheetContext);
    if (router == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              'Con Navigator básico no puedes abrir "$route". ¡Lo resolveremos con go_router en el PASO 10!',
            ),
          ),
        );
      return;
    }
    if (push) {
      router.push(route);
    } else {
      router.go(route);
    }
  }

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.link_rounded, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Simulador de Links (go_router)',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              if (currentLocation != null) ...[
                const SizedBox(height: 6),
                Text(
                  'Ruta actual: $currentLocation',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
              const SizedBox(height: 6),
              Text(
                router == null
                    ? 'Aún estás usando Navigator básico. Prueba tocar un link para ver por qué necesitamos go_router:'
                    : 'Simula abrir un enlace compartido desde WhatsApp o una notificación:',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              _SimulatedLinkTile(
                icon: Icons.movie_rounded,
                title: 'Link directo a Dune: Parte Dos',
                route: '/movie/dune-2',
                badge: 'push (:id)',
                onTap: () => navigateSimulated(
                  sheetContext,
                  '/movie/dune-2',
                  push: true,
                ),
              ),
              _SimulatedLinkTile(
                icon: Icons.rocket_launch_rounded,
                title: 'Link directo a Interstellar',
                route: '/movie/interstellar',
                badge: 'push (:id)',
                onTap: () => navigateSimulated(
                  sheetContext,
                  '/movie/interstellar',
                  push: true,
                ),
              ),
              _SimulatedLinkTile(
                icon: Icons.lock_outline_rounded,
                title: 'Entrar a Perfil (probar guard redirect)',
                route: '/profile',
                badge: 'go (guard)',
                onTap: () => navigateSimulated(sheetContext, '/profile'),
              ),
              _SimulatedLinkTile(
                icon: Icons.broken_image_outlined,
                title: 'Link roto / ruta inexistente',
                route: '/escena-que-no-existe',
                badge: '404',
                isError: true,
                onTap: () => navigateSimulated(
                  sheetContext,
                  '/escena-que-no-existe',
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _SimulatedLinkTile extends StatelessWidget {
  const _SimulatedLinkTile({
    required this.icon,
    required this.title,
    required this.route,
    required this.badge,
    required this.onTap,
    this.isError = false,
  });

  final IconData icon;
  final String title;
  final String route;
  final String badge;
  final VoidCallback onTap;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          icon,
          color: isError ? colorScheme.error : colorScheme.primary,
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('toktik://$route'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isError
                ? colorScheme.errorContainer
                : colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            badge,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isError
                  ? colorScheme.onErrorContainer
                  : colorScheme.onSecondaryContainer,
            ),
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
