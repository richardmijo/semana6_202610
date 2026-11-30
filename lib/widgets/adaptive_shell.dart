import 'package:flutter/material.dart';

import '../core/responsive/screen_inspector_overlay.dart';
import '../core/responsive/screen_size.dart';
import '../core/state/app_state.dart';
import '../features/explore/explore_screen.dart';
import '../features/feed/feed_screen.dart';
import '../features/profile/profile_screen.dart';
import 'link_simulator_sheet.dart';

/// Contenedor principal con IndexedStack usado durante el LUNES (antes de go_router).
/// El JUEVES (PASO 14) reutilizaremos directamente `AdaptiveShell` dentro de
/// `StatefulShellRoute.indexedStack`.
class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _selectedIndex = 0;

  static const _pages = [
    FeedScreen(),
    ExploreScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AdaptiveShell(
      selectedIndex: _selectedIndex,
      onSelectTab: (index) => setState(() => _selectedIndex = index),
      currentRoute: const ['feed', 'explore', 'profile'][_selectedIndex],
      child: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
    );
  }
}

/// Shell adaptable reutilizable para Navigator y go_router.
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({
    super.key,
    required this.selectedIndex,
    required this.onSelectTab,
    required this.child,
    this.currentRoute,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectTab;
  final Widget child;
  final String? currentRoute;

  static const _destinations = [
    (
      label: 'Para ti',
      icon: Icons.play_circle_outline_rounded,
      selectedIcon: Icons.play_circle_filled_rounded,
    ),
    (
      label: 'Explorar',
      icon: Icons.grid_view_outlined,
      selectedIcon: Icons.grid_view_rounded,
    ),
    (
      label: 'Perfil',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenSize = ScreenSize.fromContext(context);
    final appState = AppStateScope.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    final bodyWithInspector = Stack(
      children: [
        child,
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                if (appState.showScreenInspector)
                  Flexible(
                    child: ScreenInspectorChip(currentRoute: currentRoute),
                  ),
                const Spacer(),
                _QuickTopButton(
                  tooltip: 'Cambiar modo claro / oscuro',
                  icon: appState.isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  onTap: appState.toggleThemeMode,
                ),
                const SizedBox(width: 8),
                _QuickTopButton(
                  tooltip: 'Simular Deep Link (go_router)',
                  icon: Icons.link_rounded,
                  onTap: () => showLinkSimulatorSheet(
                    context,
                    currentLocation: currentRoute,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    // TODO PASO 6A:
    // Actualmente SIEMPRE se muestra NavigationBar abajo, incluso en horizontal/tablet.
    // Cuando `!screenSize.isCompact` (Medium o Expanded), devuelve un Scaffold
    // con un `Row` que tenga un `NavigationRail` a la izquierda
    // (`extended: screenSize.isExpanded`, `labelType` adecuado) + VerticalDivider
    // + `Expanded(child: bodyWithInspector)`.
    // Pista: usa `screenSize`, `colorScheme`, `selectedIndex`, `onSelectTab` y `_destinations`.
    final _ = (screenSize, colorScheme);

    return Scaffold(
      body: bodyWithInspector,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelectTab,
        destinations: _destinations
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _QuickTopButton extends StatelessWidget {
  const _QuickTopButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: colorScheme.inverseSurface.withValues(alpha: 0.85),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(
              icon,
              size: 18,
              color: colorScheme.onInverseSurface,
            ),
          ),
        ),
      ),
    );
  }
}
