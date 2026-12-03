import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/responsive/screen_inspector_overlay.dart';
import '../core/responsive/screen_size.dart';
import '../core/router/app_routes.dart';
import '../core/state/app_state.dart';
import '../features/explore/explore_screen.dart';
import '../features/feed/feed_screen.dart';
import '../features/profile/profile_screen.dart';
import 'link_simulator_sheet.dart';

/// Contenedor con IndexedStack usado con Navigator 1.0 (`navigator_routes.dart`).
/// Con `go_router`, `StatefulShellRoute.indexedStack` reutiliza directamente `AdaptiveShell`.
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

  static const _routes = [
    AppRoutes.feed,
    AppRoutes.explore,
    AppRoutes.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return AdaptiveShell(
      selectedIndex: _selectedIndex,
      onSelectTab: (index) => setState(() => _selectedIndex = index),
      currentRoute: _routes[_selectedIndex],
      child: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
    );
  }
}

/// Shell adaptable reutilizable para Navigator 1.0 y `go_router`:
/// - COMPACT (< 600): NavigationBar inferior.
/// - MEDIUM / EXPANDED (>= 600): NavigationRail lateral.
/// Además muestra un `Badge` reactivo con el total de likes leído desde Provider.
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
      icon: Icons.play_arrow_outlined,
      selectedIcon: Icons.play_arrow_rounded,
    ),
    (
      label: 'Explorar',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
    ),
    (
      label: 'Perfil',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
    ),
  ];

  Widget _buildIcon(IconData icon, {required int index, required int totalLikes}) {
    // Ejemplo visual de Provider: el contador de likes del Feed actualiza
    // automáticamente el badge de la pestaña Perfil sin pasar argumentos.
    if (index == 2 && totalLikes > 0) {
      return Badge.count(count: totalLikes, child: Icon(icon));
    }
    return Icon(icon);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = ScreenSize.fromContext(context);
    final appState = context.watch<AppState>();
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
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  onTap: () => context.read<AppState>().toggleThemeMode(),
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

    if (screenSize.isCompact) {
      return Scaffold(
        body: bodyWithInspector,
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: colorScheme.outlineVariant, width: 0.8),
            ),
          ),
          child: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelectTab,
            destinations: List.generate(_destinations.length, (i) {
              final d = _destinations[i];
              return NavigationDestination(
                icon: _buildIcon(
                  d.icon,
                  index: i,
                  totalLikes: appState.totalLikes,
                ),
                selectedIcon: _buildIcon(
                  d.selectedIcon,
                  index: i,
                  totalLikes: appState.totalLikes,
                ),
                label: d.label,
              );
            }),
          ),
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: screenSize.isExpanded,
            labelType: screenSize.isExpanded
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelectTab,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: colorScheme.onPrimary,
                      size: 20,
                    ),
                  ),
                  if (screenSize.isExpanded) ...[
                    const SizedBox(width: 10),
                    Text(
                      'TokTik',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.3,
                          ),
                    ),
                  ],
                ],
              ),
            ),
            destinations: List.generate(_destinations.length, (i) {
              final d = _destinations[i];
              return NavigationRailDestination(
                icon: _buildIcon(
                  d.icon,
                  index: i,
                  totalLikes: appState.totalLikes,
                ),
                selectedIcon: _buildIcon(
                  d.selectedIcon,
                  index: i,
                  totalLikes: appState.totalLikes,
                ),
                label: Text(d.label),
              );
            }),
          ),
          VerticalDivider(width: 1, color: colorScheme.outlineVariant),
          Expanded(child: bodyWithInspector),
        ],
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
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.black.withValues(alpha: 0.56),
        shape: CircleBorder(
          side: BorderSide(color: Colors.white.withValues(alpha: 0.16)),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Icon(icon, size: 17, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
