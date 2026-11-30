import 'dart:ui';

import 'package:flutter/material.dart';

/// Clases de tamaño oficiales de Material 3 (Window Size Classes):
/// - compact:  < 600 dp  (celulares en vertical)
/// - medium:   600–839 dp (tablets pequeñas / pantallas medianas)
/// - expanded: >= 840 dp (celulares modernos en horizontal / tablets grandes)
enum ScreenSize {
  compact,
  medium,
  expanded;

  // TODO PASO 4:
  // Reemplaza este retorno fijo usando los breakpoints de Material 3:
  // - width < 600  -> ScreenSize.compact
  // - width < 840  -> ScreenSize.medium
  // - >= 840       -> ScreenSize.expanded
  // Luego gira el celular/emulador y mira cómo cambia el chip superior.
  static ScreenSize fromWidth(double width) {
    if(width<600) return ScreenSize.compact;
    if(width<840) return ScreenSize.medium;
    return ScreenSize.expanded;
  }

  /// Usa MediaQuery.sizeOf(context) para leer el tamaño de la ventana entera
  /// sin reconstruir el widget por cambios ajenos al tamaño.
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
