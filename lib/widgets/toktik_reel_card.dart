import 'package:flutter/material.dart';

import '../core/state/app_state.dart';
import '../data/mock_movies.dart';

/// Tarjeta principal de un clip de cine estilo TikTok (pieza LEGO lista).
class TokTikReelCard extends StatefulWidget {
  const TokTikReelCard({
    super.key,
    required this.movie,
    required this.onOpenDetail,
    required this.onShareLink,
    this.compactOverlay = false,
  });

  final Movie movie;
  final VoidCallback onOpenDetail;
  final VoidCallback onShareLink;
  final bool compactOverlay;

  @override
  State<TokTikReelCard> createState() => _TokTikReelCardState();
}

class _TokTikReelCardState extends State<TokTikReelCard> {
  bool _isPlaying = true;

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final movie = widget.movie;
    final isLiked = appState.isLiked(movie.id);
    final isSaved = appState.isSaved(movie.id);
    final userRating = appState.ratingFor(movie.id);
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => setState(() => _isPlaying = !_isPlaying),
      child: Container(
        margin: widget.compactOverlay
            ? const EdgeInsets.all(12)
            : EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: widget.compactOverlay
              ? BorderRadius.circular(24)
              : BorderRadius.zero,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: movie.accentColors,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              right: -36,
              top: 64,
              child: Icon(
                movie.icon,
                size: 240,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.35, 0.72, 1.0],
                  colors: [
                    Colors.black.withValues(alpha: 0.45),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.35),
                    Colors.black.withValues(alpha: 0.80),
                  ],
                ),
              ),
            ),

            // Centro: indicador de reproducción/pausa
            Positioned.fill(
              bottom: 150,
              top: 48,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isShort = constraints.maxHeight < 210;
                  return Center(
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            padding: EdgeInsets.all(isShort ? 12 : 20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black.withValues(
                                alpha: _isPlaying ? 0.28 : 0.62,
                              ),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                                width: 1.5,
                              ),
                            ),
                            child: Icon(
                              _isPlaying
                                  ? movie.icon
                                  : Icons.play_arrow_rounded,
                              size: isShort ? 30 : 46,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.45),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _isPlaying
                                  ? '▶ ${movie.clipTitle}'
                                  : '⏸ En pausa • Toca para reanudar',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (!isShort) ...[
                            const SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                              ),
                              child: Text(
                                movie.quote,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.90),
                                  fontSize: 14,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Barra de acciones a la derecha (estilo TikTok)
            Positioned(
              right: 12,
              top: 44,
              bottom: 20,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ReelActionButton(
                        icon: isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        label: _formatCount(
                          movie.likesCount + (isLiked ? 1 : 0),
                        ),
                        iconColor: isLiked ? colorScheme.primary : Colors.white,
                        onTap: () => appState.toggleLike(movie.id),
                      ),
                      const SizedBox(height: 12),
                      _ReelActionButton(
                        icon: isSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        label: isSaved ? 'Guardada' : 'Guardar',
                        iconColor: isSaved
                            ? colorScheme.tertiaryContainer
                            : Colors.white,
                        onTap: () => appState.toggleSaved(movie.id),
                      ),
                      const SizedBox(height: 12),
                      _ReelActionButton(
                        icon: Icons.movie_filter_rounded,
                        label: 'Ver ficha',
                        iconColor: Colors.white,
                        highlightColor: colorScheme.primary,
                        onTap: widget.onOpenDetail,
                      ),
                      const SizedBox(height: 12),
                      _ReelActionButton(
                        icon: Icons.link_rounded,
                        label: 'Link',
                        iconColor: Colors.white,
                        onTap: widget.onShareLink,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Tarjeta inferior de información (¡AQUÍ ESTÁ EL PASO 2!)
            Positioned(
              left: 14,
              right: 84,
              bottom: 20,
              child: ReelInfoCard(
                movie: movie,
                userRating: userRating,
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================================
/// LA "TARJETA REBELDE" — BUG DIDÁCTICO DEL PASO 2
/// ============================================================================
/// Al activar el Modo Oscuro (PASO 1), nota cómo esta tarjeta queda blanca
/// brillante y con colores quemados (Colors.white, Colors.black87, Colors.grey).
///
/// TODO PASO 2:
/// Reemplaza TODOS los colores quemados por roles de `Theme.of(context).colorScheme`:
/// - Fondo tarjeta: colorScheme.surfaceContainerHighest.withValues(alpha: 0.92)
/// - Badge género:  colorScheme.primaryContainer / colorScheme.onPrimaryContainer
/// - Título y nota: colorScheme.onSurface
/// - Sinopsis:      colorScheme.onSurfaceVariant
/// - Tags/estrella: colorScheme.primary
class ReelInfoCard extends StatelessWidget {
  const ReelInfoCard({
    super.key,
    required this.movie,
    required this.userRating,
    required this.onOpenDetail,
  });

  final Movie movie;
  final int? userRating;
  final VoidCallback onOpenDetail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      // ❌ BUG INTENCIONAL (PASO 2): color quemado que ignora el Modo Oscuro
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onOpenDetail,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      // ❌ BUG INTENCIONAL (PASO 2)
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${movie.genre} • ${movie.year}',
                      style: textTheme.labelSmall?.copyWith(
                        // ❌ BUG INTENCIONAL (PASO 2)
                        color: Colors.red.shade900,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 15,
                        // ❌ BUG INTENCIONAL (PASO 2)
                        color: Colors.red,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        userRating != null
                            ? '${movie.rating} (Tú: $userRating★)'
                            : '${movie.rating}',
                        style: textTheme.labelMedium?.copyWith(
                          // ❌ BUG INTENCIONAL (PASO 2)
                          color: Colors.black87,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                movie.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  // ❌ BUG INTENCIONAL (PASO 2)
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                movie.synopsis,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  // ❌ BUG INTENCIONAL (PASO 2)
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                children: movie.tags
                    .map(
                      (tag) => Text(
                        tag,
                        style: textTheme.labelSmall?.copyWith(
                          // ❌ BUG INTENCIONAL (PASO 2)
                          color: Colors.red,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReelActionButton extends StatelessWidget {
  const _ReelActionButton({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.onTap,
    this.highlightColor,
  });

  final IconData icon;
  final String label;
  final Color iconColor;
  final Color? highlightColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: (highlightColor ?? Colors.black).withValues(
            alpha: highlightColor != null ? 0.90 : 0.45,
          ),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Icon(icon, color: iconColor, size: 24),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            shadows: [Shadow(blurRadius: 4, color: Colors.black87)],
          ),
        ),
      ],
    );
  }
}
