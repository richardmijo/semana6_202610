import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/router/app_routes.dart';

/// Hoja educativa sin overflows (isScrollControlled + SingleChildScrollView)
/// para probar Deep Links, parámetros :id, guards y pantalla 404 en el emulador.
Future<void> showLinkSimulatorSheet(
  BuildContext context, {
  String? currentLocation,
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;
  final router = GoRouter.maybeOf(context);

  void openRoute(
    BuildContext sheetContext,
    String route, {
    bool push = false,
  }) {
    Navigator.pop(sheetContext);
    if (router == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              'Con Navigator básico no puedes abrir "$route". ¡Activa go_router en el PASO 10!',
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
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final maxHeight = MediaQuery.sizeOf(sheetContext).height * 0.78;

      return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.link_rounded,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Simulador de Deep Links',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (currentLocation != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          currentLocation,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  router == null
                      ? 'Aún usas Navigator básico. Toca un enlace para ver por qué migramos a go_router:'
                      : 'Prueba abrir rutas como si llegaran desde WhatsApp o una notificación:',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                Material(
                  color: colorScheme.surfaceContainer,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _LinkRow(
                        icon: Icons.local_movies_outlined,
                        title: 'Dune: Parte Dos',
                        route: AppRoutes.movieDetailPath('dune-2'),
                        badge: 'push :id',
                        onTap: () => openRoute(
                          sheetContext,
                          AppRoutes.movieDetailPath('dune-2'),
                          push: true,
                        ),
                      ),
                      Divider(height: 1, color: colorScheme.outlineVariant),
                      _LinkRow(
                        icon: Icons.public_rounded,
                        title: 'Interstellar',
                        route: AppRoutes.movieDetailPath('interstellar'),
                        badge: 'push :id',
                        onTap: () => openRoute(
                          sheetContext,
                          AppRoutes.movieDetailPath('interstellar'),
                          push: true,
                        ),
                      ),
                      Divider(height: 1, color: colorScheme.outlineVariant),
                      _LinkRow(
                        icon: Icons.lock_outline_rounded,
                        title: 'Perfil (probar guard redirect)',
                        route: AppRoutes.profile,
                        badge: 'go guard',
                        onTap: () => openRoute(sheetContext, AppRoutes.profile),
                      ),
                      Divider(height: 1, color: colorScheme.outlineVariant),
                      _LinkRow(
                        icon: Icons.error_outline_rounded,
                        title: 'Ruta inexistente (probar 404)',
                        route: '/escena-no-existe',
                        badge: '404',
                        isError: true,
                        onTap: () =>
                            openRoute(sheetContext, '/escena-no-existe'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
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
    final textTheme = Theme.of(context).textTheme;
    final cleanUri = 'toktik://${route.startsWith('/') ? route.substring(1) : route}';

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isError ? colorScheme.error : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    cleanUri,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isError
                    ? colorScheme.error.withValues(alpha: 0.14)
                    : colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                badge,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isError ? colorScheme.error : colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
