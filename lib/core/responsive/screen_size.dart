import 'package:flutter/material.dart';

/// Clases de tamaño oficiales de Material 3 (Window Size Classes):
/// - compact:  < 600 dp  (celulares en vertical)
/// - medium:   600–839 dp (tablets pequeñas / celulares grandes en horizontal)
/// - expanded: >= 840 dp (tablets grandes / celulares modernos en horizontal / web)
enum ScreenSize {
  compact,
  medium,
  expanded;

  static ScreenSize fromWidth(double width) {
    if (width < 600) return ScreenSize.compact;
    if (width < 840) return ScreenSize.medium;
    return ScreenSize.expanded;
  }

  /// Usa MediaQuery.sizeOf(context) en lugar de MediaQuery.of(context).size
  /// para evitar reconstrucciones innecesarias cuando solo cambia el teclado o brillo.
  static ScreenSize fromContext(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return fromWidth(width);
  }

  String get label => switch (this) {
        ScreenSize.compact => 'COMPACT (<600)',
        ScreenSize.medium => 'MEDIUM (600-839)',
        ScreenSize.expanded => 'EXPANDED (≥840)',
      };

  bool get isCompact => this == ScreenSize.compact;
  bool get isMedium => this == ScreenSize.medium;
  bool get isExpanded => this == ScreenSize.expanded;
}
