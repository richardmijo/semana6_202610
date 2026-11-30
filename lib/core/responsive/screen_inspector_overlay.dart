import 'package:flutter/material.dart';

import 'screen_size.dart';

/// Chip educativo que muestra en tiempo real el ancho/alto de MediaQuery
/// y la clase de tamaño actual (COMPACT / MEDIUM / EXPANDED).
/// Ideal para girar el celular o emulador en clase y ver el cambio al instante.
class ScreenInspectorChip extends StatelessWidget {
  const ScreenInspectorChip({super.key, this.currentRoute});

  final String? currentRoute;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final screenSize = ScreenSize.fromWidth(size.width);
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colorScheme.inverseSurface.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            switch (screenSize) {
              ScreenSize.compact => Icons.smartphone_rounded,
              ScreenSize.medium => Icons.tablet_android_rounded,
              ScreenSize.expanded => Icons.desktop_windows_rounded,
            },
            size: 14,
            color: colorScheme.onInverseSurface,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              currentRoute != null
                  ? '${size.width.toInt()}×${size.height.toInt()} • ${screenSize.name.toUpperCase()}  |  $currentRoute'
                  : '${size.width.toInt()}×${size.height.toInt()} • ${screenSize.name.toUpperCase()}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: colorScheme.onInverseSurface,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
