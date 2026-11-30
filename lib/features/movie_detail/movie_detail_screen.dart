import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../data/mock_movies.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movie});

  final Movie movie;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  int _selectedStars = 5;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final existing = AppStateScope.of(context).ratingFor(widget.movie.id);
    if (existing != null) {
      _selectedStars = existing;
    }
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final appState = AppStateScope.of(context);
    final relatedMovies =
        mockMovies.where((m) => m.id != movie.id).take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        leading: IconButton(
          tooltip: 'Volver',
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            // TODO PASO 7:
            // Cierra esta pantalla usando `Navigator.pop(context)`.
            // (En PASO 11 con go_router: si `context.canPop()`, haz `context.pop()`,
            //  si no `context.go('/feed')` para soportar Deep Links directos).
            Navigator.maybePop(context);
          },
        ),
        actions: [
          IconButton(
            tooltip: 'Guardar',
            icon: Icon(
              appState.isSaved(movie.id)
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
            ),
            onPressed: () => appState.toggleSaved(movie.id),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Banner cinemático
              Container(
                height: 200,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: movie.accentColors,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Chip(label: Text('${movie.genre} • ${movie.year}')),
                        Icon(movie.icon, color: Colors.white, size: 36),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.title,
                          style: textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Dirigida por ${movie.director} • ${movie.duration}',
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Sinopsis',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(movie.synopsis, style: textTheme.bodyLarge),
              const SizedBox(height: 20),

              // Tarjeta para devolver datos (PASO 8)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Calificar y devolver resultado',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Al guardar, esta pantalla se cierra devolviendo el número de estrellas a la pantalla anterior.',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          final star = index + 1;
                          return IconButton(
                            onPressed: () =>
                                setState(() => _selectedStars = star),
                            icon: Icon(
                              star <= _selectedStars
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              size: 34,
                              color: colorScheme.primary,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () {
                            // TODO PASO 8:
                            // Guarda la calificación en `appState.setRating(movie.id, _selectedStars)`
                            // y devuelve `_selectedStars` usando `Navigator.pop(context, _selectedStars)`
                            // (o `context.pop(_selectedStars)` en go_router).
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'TODO PASO 8: Devolver calificación con Navigator.pop(context, _selectedStars)',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_rounded),
                          label: Text('Guardar $_selectedStars ★ y volver'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Para el PASO 11 (Jueves): comparar context.push vs context.go
              Text(
                'También te puede gustar (PASO 11: push vs go)',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              ...relatedMovies.map(
                (other) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: other.accentColors.last,
                      child: Icon(other.icon, color: Colors.white),
                    ),
                    title: Text(
                      other.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('/movie/${other.id}'),
                    trailing: Wrap(
                      spacing: 6,
                      children: [
                        TextButton(
                          onPressed: () {
                            // TODO PASO 11: context.push('/movie/${other.id}')
                          },
                          child: const Text('push'),
                        ),
                        FilledButton.tonal(
                          onPressed: () {
                            // TODO PASO 11: context.go('/movie/${other.id}')
                          },
                          child: const Text('go'),
                        ),
                      ],
                    ),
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
