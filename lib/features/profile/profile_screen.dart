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
            padding: const EdgeInsets.fromLTRB(16, 52, 16, 24),
            children: [
              // Cabecera de perfil
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: colorScheme.primaryContainer,
                        child: Icon(
                          Icons.person_rounded,
                          size: 30,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cinéfilo UIDE',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '${appState.likedMovieIds.length} likes • '
                              '${appState.savedMovieIds.length} guardadas • '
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
                ),
              ),
              const SizedBox(height: 16),

              // Bloque 1: Laboratorio de Tema, Roles de Color y Contraste
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Laboratorio de Tema y Contraste',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Modo oscuro'),
                        subtitle: const Text(
                          'Alterna ThemeMode.dark y ThemeMode.light en vivo',
                        ),
                        value: appState.isDarkMode,
                        onChanged: appState.setDarkMode,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Chip Inspector de Pantalla'),
                        subtitle: const Text(
                          'Muestra MediaQuery (dp), clase de tamaño y ruta actual',
                        ),
                        value: appState.showScreenInspector,
                        onChanged: (_) => appState.toggleScreenInspector(),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Color semilla (ColorScheme.fromSeed):',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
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
                              // TODO PASO 3:
                              // Cambia el color semilla en vivo con:
                              //   appState.setSeedColor(option.color);
                              // y observa cómo TODOS los roles de abajo recalculan su contraste.
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  const SnackBar(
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
                        'Pares de roles de color (contraste garantizado):',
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
                            label: 'surfaceContainerHighest / onSurface',
                            background: colorScheme.surfaceContainerHighest,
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
              ),
              const SizedBox(height: 16),

              // Películas guardadas
              if (appState.savedMovieIds.isNotEmpty) ...[
                Text(
                  'Mi Lista Guardada',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                ...appState.savedMovieIds.map((id) {
                  final movie = findMovieById(id);
                  if (movie == null) return const SizedBox.shrink();
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: movie.accentColors.last,
                        child: Icon(movie.icon, color: Colors.white),
                      ),
                      title: Text(movie.title),
                      subtitle: Text('${movie.genre} • ${movie.year}'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        // TODO PASO 11 (Jueves): context.push('/movie/${movie.id}')
                      },
                    ),
                  );
                }),
                const SizedBox(height: 16),
              ],

              // Control de sesión (PASO 9B y PASO 13)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Sesión y Pila de Navegación',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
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
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Cerrar sesión / Ir a Login'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
