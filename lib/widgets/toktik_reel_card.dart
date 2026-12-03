import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/state/app_state.dart';
import '../data/mock_movies.dart';

/// Tarjeta inmersiva de un reel de cine estilo TikTok.
/// Usa fotogramas 9:16 reales (assets/posters/), tipografía editorial directa
/// sobre viñeta oscura y barra lateral limpia al estilo de apps nativas.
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

class _TokTikReelCardState extends State<TokTikReelCard>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = true;
  late final AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _progressController.repeat();
      } else {
        _progressController.stop();
      }
    });
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  void _showCommentsSheet(BuildContext context) {
    final movie = widget.movie;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final maxHeight = MediaQuery.sizeOf(sheetContext).height * 0.65;
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Comentarios (${movie.commentsCount})',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...movie.comments.map(
                    (comment) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: colorScheme.surfaceContainerHigh,
                            child: Text(
                              comment.author.substring(0, 1),
                              style: textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${comment.author}  ${comment.handle}',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  comment.text,
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Provider: context.watch escucha cambios de likes, guardados y notas.
    final appState = context.watch<AppState>();
    final movie = widget.movie;
    final isLiked = appState.isLiked(movie.id);
    final isSaved = appState.isSaved(movie.id);
    final userRating = appState.ratingFor(movie.id);
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: _togglePlay,
      onDoubleTap: () {
        if (!isLiked) context.read<AppState>().toggleLike(movie.id);
      },
      child: Container(
        margin: widget.compactOverlay
            ? const EdgeInsets.fromLTRB(12, 8, 12, 12)
            : EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: widget.compactOverlay
              ? BorderRadius.circular(20)
              : BorderRadius.zero,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Fotograma cinematográfico 9:16 real a pantalla completa
            AnimatedScale(
              scale: _isPlaying ? 1.03 : 1.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              child: Image.asset(
                movie.posterAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: movie.accentColors,
                    ),
                  ),
                ),
              ),
            ),

            // Viñeta cinemática sutil (superior e inferior para legibilidad natural)
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.22, 0.56, 1.0],
                  colors: [
                    Colors.black.withValues(alpha: 0.55),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.18),
                    Colors.black.withValues(alpha: 0.88),
                  ],
                ),
              ),
            ),

            // Ícono discreto de Play SOLO cuando el clip está en pausa
            if (!_isPlaying)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.50),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 46,
                    color: Colors.white,
                  ),
                ),
              ),

            // Barra de acciones lateral derecha (estilo nativo TikTok)
            Positioned(
              right: 10,
              top: 56,
              bottom: 18,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Mini póster circular del canal/director
                      GestureDetector(
                        onTap: widget.onOpenDetail,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.bottomCenter,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.8,
                                ),
                                image: DecorationImage(
                                  image: AssetImage(movie.posterAsset),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -7,
                              child: Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.add_rounded,
                                  size: 13,
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      _ReelActionIcon(
                        icon: isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        label: _formatCount(
                          movie.likesCount + (isLiked ? 1 : 0),
                        ),
                        color: isLiked ? const Color(0xFFFF2D55) : Colors.white,
                        onTap: () =>
                            context.read<AppState>().toggleLike(movie.id),
                      ),
                      const SizedBox(height: 16),
                      _ReelActionIcon(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: _formatCount(movie.commentsCount),
                        color: Colors.white,
                        onTap: () => _showCommentsSheet(context),
                      ),
                      const SizedBox(height: 16),
                      _ReelActionIcon(
                        icon: isSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        label: isSaved ? 'En lista' : 'Guardar',
                        color: isSaved ? const Color(0xFFFFC107) : Colors.white,
                        onTap: () =>
                            context.read<AppState>().toggleSaved(movie.id),
                      ),
                      const SizedBox(height: 16),
                      _ReelActionIcon(
                        icon: Icons.near_me_outlined,
                        label: 'Link',
                        color: Colors.white,
                        onTap: widget.onShareLink,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Contenido editorial inferior izquierdo (directo sobre el video)
            Positioned(
              left: 16,
              right: 76,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${movie.directorHandle}  •  ${movie.year}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      shadows: [Shadow(blurRadius: 6, color: Colors.black87)],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movie.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.4,
                      shadows: [Shadow(blurRadius: 8, color: Colors.black87)],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movie.synopsis,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 13,
                      height: 1.3,
                      shadows: const [
                        Shadow(blurRadius: 6, color: Colors.black87),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    movie.tags.join('  '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.78),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.music_note_rounded,
                        size: 14,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          movie.soundtrack,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Barra compacta de ficha (usa roles de ColorScheme para
                  // adaptarse automáticamente entre modo claro y oscuro)
                  ReelInfoCard(
                    movie: movie,
                    userRating: userRating,
                    onOpenDetail: widget.onOpenDetail,
                  ),
                ],
              ),
            ),

            // Barra de progreso fina de 2px al fondo (como reels reales)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AnimatedBuilder(
                animation: _progressController,
                builder: (context, _) {
                  return LinearProgressIndicator(
                    value: _progressController.value,
                    minHeight: 2.2,
                    backgroundColor: Colors.white.withValues(alpha: 0.18),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.white.withValues(alpha: 0.90),
                    ),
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

/// Barra compacta de "Ver ficha" al pie del reel.
/// SOLUCIÓN: Usa roles semánticos de `Theme.of(context).colorScheme` para
/// mantener un contraste impecable en modo claro y modo oscuro.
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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.92),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onOpenDetail,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            children: [
              Icon(
                Icons.local_movies_rounded,
                size: 16,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  userRating != null
                      ? 'Ver ficha  •  ${movie.duration}  •  Tu nota: $userRating★'
                      : 'Ver ficha completa  •  ${movie.genre}  •  ★ ${movie.rating}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReelActionIcon extends StatelessWidget {
  const _ReelActionIcon({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 30,
            shadows: const [
              Shadow(blurRadius: 10, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              shadows: [Shadow(blurRadius: 6, color: Colors.black87)],
            ),
          ),
        ],
      ),
    );
  }
}
