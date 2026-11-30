import 'package:flutter/material.dart';

import 'screen_size.dart';

/// Pill educativo discreto que muestra en vivo el tamaño de MediaQuery,
/// la clase de tamaño (COMPACT / MEDIUM / EXPANDED) y la ruta actual.
class ScreenInspectorChip extends StatelessWidget {
  const ScreenInspectorChip({super.key, this.currentRoute});

  final String? currentRoute;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final screenSize = ScreenSize.fromWidth(size.width);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.58),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.16),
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
            size: 12,
            color: Colors.white.withValues(alpha: 0.85),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              currentRoute != null
                  ? '${size.width.toInt()}×${size.height.toInt()} • ${screenSize.name.toUpperCase()} • $currentRoute'
                  : '${size.width.toInt()}×${size.height.toInt()} • ${screenSize.name.toUpperCase()}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
