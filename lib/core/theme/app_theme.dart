import 'package:flutter/material.dart';

/// Paletas semilla disponibles para el Laboratorio de Tema en Perfil.
class CinemaSeedOption {
  const CinemaSeedOption(this.name, this.color);

  final String name;
  final Color color;
}

const List<CinemaSeedOption> cinemaSeedOptions = [
  CinemaSeedOption('Rojo Cine', Color(0xFFE50914)),
  CinemaSeedOption('Sci-Fi Morado', Color(0xFF7C4DFF)),
  CinemaSeedOption('Ámbar Clásico', Color(0xFFD97706)),
  CinemaSeedOption('Teal Neón', Color(0xFF00A896)),
];

class AppTheme {
  const AppTheme._();

  // TODO PASO 1A:
  // Configura el tema claro usando Material 3 y ColorScheme.fromSeed:
  //   final colorScheme = ColorScheme.fromSeed(
  //     seedColor: seedColor,
  //     brightness: Brightness.light,
  //   );
  // y pásalo a _buildTheme(colorScheme).
  static ThemeData light(Color seedColor) {
    return ThemeData(useMaterial3: true);
  }

  // TODO PASO 1B:
  // Configura el tema oscuro usando ColorScheme.fromSeed con Brightness.dark
  // y pásalo a _buildTheme(colorScheme).
  // (Luego conéctalo en lib/main.dart con darkTheme y themeMode).
  static ThemeData dark(Color seedColor) {
    return ThemeData(useMaterial3: true);
  }

  // Pieza LEGO ya lista: aplica el ColorScheme a AppBar, Cards y botones.
  // ignore: unused_element
  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        indicatorColor: colorScheme.secondaryContainer,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        indicatorColor: colorScheme.secondaryContainer,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
