import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../data/mock_movies.dart';
import '../../widgets/movie_poster_tile.dart';
import '../movie_detail/movie_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedGenre = 'Todos';

  List<Movie> get _filteredMovies {
    if (_selectedGenre == 'Todos') return mockMovies;
    return mockMovies.where((m) => m.genre == _selectedGenre).toList();
  }

  Future<void> _openMovie(Movie movie) async {
    // TODO PASO 7/8 (Lunes) y PASO 11 (Jueves):
    // Primero usa `await Navigator.push<int>(...)` hacia `MovieDetailScreen(movie: movie)`
    // y el jueves cámbialo por `await context.push<int>('/movie/${movie.id}')`.
    final _ = MovieDetailScreen;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('TODO PASO 7: Abrir ficha de "${movie.title}"'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final appState = AppStateScope.of(context);
    final movies = _filteredMovies;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 52, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cartelera TokTik',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Gira la pantalla para ver cómo LayoutBuilder calcula las columnas según el ancho disponible.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: movieGenres.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final genre = movieGenres[index];
                  return FilterChip(
                    selected: genre == _selectedGenre,
                    label: Text(genre),
                    onSelected: (_) => setState(() => _selectedGenre = genre),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // TODO PASO 5 (LayoutBuilder):
            // Envuelve el contenido dentro de un `LayoutBuilder(builder: (context, constraints) { ... })`.
            // Usa `constraints.maxWidth` (¡no MediaQuery!) para calcular:
            //   - < 520  -> 2 columnas
            //   - < 820  -> 3 columnas
            //   - >= 820 -> 4 columnas
            // Muestra también un badge con `constraints.maxWidth.toInt()` para compararlo
            // con el ancho total de MediaQuery que sale en el chip superior.
            Expanded(
              child: GridView.builder(
                itemCount: movies.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // ❌ Fijo por ahora (cambiar en PASO 5)
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final movie = movies[index];
                  return MoviePosterTile(
                    movie: movie,
                    userRating: appState.ratingFor(movie.id),
                    onTap: () => _openMovie(movie),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
