import 'package:flutter/material.dart';

import '../../core/responsive/screen_size.dart';
import '../../core/state/app_state.dart';
import '../../data/mock_movies.dart';
import '../../widgets/link_simulator_sheet.dart';
import '../../widgets/toktik_reel_card.dart';
import '../movie_detail/movie_detail_screen.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _openMovieDetail(Movie movie) async {
    // TODO PASO 7 (Navigator básico):
    // Abre `MovieDetailScreen(movie: movie)` usando `Navigator.push` y `MaterialPageRoute`.
    //
    // TODO PASO 8 (Devolver datos con pop + await):
    // Espera el resultado entero: `final rating = await Navigator.push<int>(...);`
    // Si `mounted && rating != null`, guarda `AppStateScope.of(context).setRating(movie.id, rating)`
    // y muestra un SnackBar con la calificación.
    //
    // TODO PASO 11 (Jueves - go_router):
    // Reemplaza `Navigator.push` por `await context.push<int>('/movie/${movie.id}')`.
    final _ = (MovieDetailScreen, AppStateScope);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            'TODO PASO 7: Navegar a "${movie.title}" con Navigator.push',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = ScreenSize.fromContext(context);
    final currentMovie = mockMovies[_currentIndex];

    final reelPager = PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: mockMovies.length,
      onPageChanged: (index) => setState(() => _currentIndex = index),
      itemBuilder: (context, index) {
        final movie = mockMovies[index];
        return TokTikReelCard(
          movie: movie,
          compactOverlay: !screenSize.isCompact,
          onOpenDetail: () => _openMovieDetail(movie),
          onShareLink: () => showLinkSimulatorSheet(context),
        );
      },
    );

    // TODO PASO 6B (Diseño Adaptable en Feed):
    // 1) Si `screenSize.isExpanded` (>= 840 dp, horizontal/tablet grande):
    //    Devuelve una vista dividida con `Row`:
    //    - Izquierda: `Expanded(flex: 5, child: reelPager)`
    //    - Derecha:   `Expanded(flex: 4, child: _ExpandedSidePanel(movie: currentMovie, onOpenDetail: () => _openMovieDetail(currentMovie)))`
    //    (¡La pieza LEGO `_ExpandedSidePanel` ya está lista aquí abajo!)
    // 2) Si `screenSize.isMedium` (600–839 dp):
    //    Centra `reelPager` dentro de `ConstrainedBox(constraints: BoxConstraints(maxWidth: 460))`.
    final _ = (currentMovie, _ExpandedSidePanel);

    return reelPager;
  }
}

/// Pieza LEGO lista para ensamblar en el PASO 6B (vista dividida Expanded).
class _ExpandedSidePanel extends StatelessWidget {
  const _ExpandedSidePanel({
    required this.movie,
    required this.onOpenDetail,
  });

  final Movie movie;
  final VoidCallback onOpenDetail;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(0, 12, 16, 12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Icon(Icons.view_sidebar_rounded, color: colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Vista Expanded (≥ 840 dp)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            movie.title,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Dir. ${movie.director} • ${movie.year} • ${movie.duration}',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Text(movie.synopsis, style: textTheme.bodyMedium),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onOpenDetail,
              icon: const Icon(Icons.star_outline_rounded),
              label: const Text('Abrir ficha y calificar'),
            ),
          ),
          const Divider(height: 28),
          Text(
            'Comentarios (${movie.comments.length})',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ...movie.comments.map(
            (comment) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${comment.author} (${comment.handle})',
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    comment.text,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
