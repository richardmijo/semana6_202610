import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_movies.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 52, 16, 28),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colorScheme.primary.withValues(
                      alpha: 0.14,
                    ),
                    child: Text(
                      'CU',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cinéfilo UIDE',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${appState.likedMovieIds.length} likes · '
                          '${appState.savedMovieIds.length} en lista · '
                          '${appState.userRatings.length} calificadas',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Bloque 1: Laboratorio de Tema, Roles de Color y Contraste
              _SectionContainer(
                title: 'Apariencia y contraste (ThemeData)',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Modo oscuro'),
                      subtitle: const Text(
                        'Alterna ThemeMode.dark y ThemeMode.light en vivo',
                      ),
                      value: appState.isDarkMode,
                      onChanged: appState.setDarkMode,
                    ),
                    Divider(height: 1, color: colorScheme.outlineVariant),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Inspector de pantalla'),
                      subtitle: const Text(
                        'Muestra MediaQuery (dp), clase de tamaño y ruta',
                      ),
                      value: appState.showScreenInspector,
                      onChanged: (_) => appState.toggleScreenInspector(),
                    ),
                    Divider(height: 16, color: colorScheme.outlineVariant),
                    Text(
                      'Color semilla (ColorScheme.fromSeed)',
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: cinemaSeedOptions.map((option) {
                        final selected = option.color == appState.seedColor;
                        return ChoiceChip(
                          selected: selected,
                          avatar: CircleAvatar(backgroundColor: option.color),
                          label: Text(option.name),
                          onSelected: (_) {
                            appState.setSeedColor(option.color);

                            // TODO PASO 3:
                            // Cambia el color semilla en vivo con:
                            //   appState.setSeedColor(option.color);
                            // y observa cómo TODOS los roles de abajo recalculan su contraste.
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  behavior: SnackBarBehavior.floating,
                                  content: Text(
                                    'TODO PASO 3: Conectar appState.setSeedColor(option.color)',
                                  ),
                                ),
                              );
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Pares de contraste (roles Material 3)',
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _ColorRoleBadge(
                          label: 'primary / onPrimary',
                          background: colorScheme.primary,
                          foreground: colorScheme.onPrimary,
                        ),
                        _ColorRoleBadge(
                          label: 'secondaryContainer / onSecondaryContainer',
                          background: colorScheme.secondaryContainer,
                          foreground: colorScheme.onSecondaryContainer,
                        ),
                        _ColorRoleBadge(
                          label: 'surfaceContainerHigh / onSurface',
                          background: colorScheme.surfaceContainerHigh,
                          foreground: colorScheme.onSurface,
                        ),
                        _ColorRoleBadge(
                          label: 'error / onError',
                          background: colorScheme.error,
                          foreground: colorScheme.onError,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (appState.savedMovieIds.isNotEmpty) ...[
                _SectionContainer(
                  title: 'Mi lista guardada',
                  child: Column(
                    children: appState.savedMovieIds.map((id) {
                      final movie = findMovieById(id);
                      if (movie == null) return const SizedBox.shrink();
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            movie.posterAsset,
                            width: 40,
                            height: 54,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          movie.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('${movie.genre} · ${movie.year}'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          // TODO PASO 11 (Jueves): context.push('/movie/${movie.id}')
                        },
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              _SectionContainer(
                title: 'Sesión y pila de navegación',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'En PASO 9B limpia toda la pila al cerrar sesión. En PASO 13 go_router bloqueará /profile automáticamente.',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: colorScheme.error,
                        foregroundColor: colorScheme.onError,
                      ),
                      onPressed: () {
                        appState.setLoggedIn(false);
                        // TODO PASO 9B (Lunes):
                        // Usa `Navigator.pushAndRemoveUntil` hacia `LoginScreen()`
                        // con `(route) => false` para borrar toda la pila.
                        //
                        // TODO PASO 11/13 (Jueves - go_router):
                        // Reemplázalo por `context.go('/login')`.
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: const Text('Cerrar sesión / Ir a Login'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionContainer extends StatelessWidget {
  const _SectionContainer({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _ColorRoleBadge extends StatelessWidget {
  const _ColorRoleBadge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
