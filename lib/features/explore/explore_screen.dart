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
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final appState = AppStateScope.of(context);
    final movies = _filteredMovies;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 50, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cartelera TokTik',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: movieGenres.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final genre = movieGenres[index];
                  return FilterChip(
                    selected: genre == _selectedGenre,
                    label: Text(genre),
                    visualDensity: VisualDensity.compact,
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
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final maxWidth = constraints.maxWidth;
                  final crossAxisCount = switch (maxWidth) {
                    < 520 => 2,
                    < 820 => 3,
                    _ => 4,
                  };

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: colorScheme.outlineVariant),
                        ),
                        child: Text(
                          'LayoutBuilder: ${maxWidth.toInt()} dp -> $crossAxisCount columnas',
                        ),
                      ),
                      Expanded(
                        child: GridView.builder(
                          itemCount: movies.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.62,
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
