import 'package:flutter/material.dart';

/// Paletas semilla para el Laboratorio de Tema en Perfil.
class CinemaSeedOption {
  const CinemaSeedOption(this.name, this.color);

  final String name;
  final Color color;
}

const List<CinemaSeedOption> cinemaSeedOptions = [
  CinemaSeedOption('Rojo Cine', Color(0xFFE50914)),
  CinemaSeedOption('Índigo Sci-Fi', Color(0xFF5B5CE6)),
  CinemaSeedOption('Ámbar 35mm', Color(0xFFD97706)),
  CinemaSeedOption('Teal Neón', Color(0xFF0D9488)),
];

class AppTheme {
  const AppTheme._();

  // TODO PASO 1A:
  // Genera el ColorScheme claro con `ColorScheme.fromSeed(seedColor: seedColor, brightness: Brightness.light)`
  // y usa `_neutralLight(base)` + `_buildTheme(colorScheme)` para tener superficies
  // limpias sin tinte rosado por defecto.
  static ThemeData light(Color seedColor) {
    final base = ColorScheme.fromSeed(
      seedColor: const Color(0xFF6B7280),
      brightness: Brightness.light,
    );
    return _buildTheme(_neutralLight(base));
  }

  // TODO PASO 1B:
  // Genera el ColorScheme oscuro con `ColorScheme.fromSeed(seedColor: seedColor, brightness: Brightness.dark)`
  // y usa `_neutralDark(base)` + `_buildTheme(colorScheme)`.
  // Luego conéctalo en `lib/main.dart` con `darkTheme` y `themeMode`.
  static ThemeData dark(Color seedColor) {
    final base = ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.dark
    );
    return _buildTheme(_neutralDark(base));
  }

  static ColorScheme _neutralLight(ColorScheme base) => base.copyWith(
        surface: const Color(0xFFF8F8FA),
        surfaceContainerLowest: const Color(0xFFFFFFFF),
        surfaceContainerLow: const Color(0xFFFFFFFF),
        surfaceContainer: const Color(0xFFF1F2F6),
        surfaceContainerHigh: const Color(0xFFE8E9F0),
        surfaceContainerHighest: const Color(0xFFDFE1EA),
        outlineVariant: const Color(0xFFE2E4EC),
      );

  // Pieza LEGO lista para usar en el PASO 1B:
  // ignore: unused_element
  static ColorScheme _neutralDark(ColorScheme base) => base.copyWith(
        surface: const Color(0xFF0A0A0D),
        surfaceContainerLowest: const Color(0xFF050507),
        surfaceContainerLow: const Color(0xFF13141A),
        surfaceContainer: const Color(0xFF191B22),
        surfaceContainerHigh: const Color(0xFF21242D),
        surfaceContainerHighest: const Color(0xFF2A2E3A),
        outlineVariant: const Color(0xFF282B36),
      );

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: isSelected
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.14),
        selectedIconTheme: IconThemeData(color: colorScheme.primary),
        unselectedIconTheme:
            IconThemeData(color: colorScheme.onSurfaceVariant),
      ),
      chipTheme: ChipThemeData(
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
