import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_poc/core/layout/breakpoints.dart';
import 'package:responsive_poc/core/theme/theme_provider.dart';
import 'package:responsive_poc/features/shell/models/nav_destination.dart';

class AdaptiveShellScaffold extends StatelessWidget {
  const AdaptiveShellScaffold({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isExpanded = Breakpoints.isExpanded(context);
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: _buildDrawer(context),
      body: Row(
        children: [
          if (isExpanded)
            NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: _onSelect,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final item in primaryDestinations)
                  NavigationRailDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: Text(item.label),
                  ),
              ],
            ),
          Expanded(child: navigationShell),
        ],
      ),
      bottomNavigationBar: isExpanded
          ? null
          : NavigationBar(
              selectedIndex: currentIndex,
              onDestinationSelected: _onSelect,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              height: 75,
              destinations: [
                for (final item in primaryDestinations)
                  NavigationDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: item.label,
                  ),
              ],
            ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Builder(
        builder: (innerContext) => IconButton(
          onPressed: () => Scaffold.of(innerContext).openDrawer(),
          icon: const Icon(Icons.menu_rounded, size: 25),
          tooltip: 'Menu',
        ),
      ),
      title: const Text(
        'Management Portal',
        style: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      actions: [
        // Theme Toggle
        Consumer(
          builder: (context, ref, child) {
            final themeMode = ref.watch(themeModeProvider);

            return IconButton(
              tooltip: themeMode == ThemeMode.dark
                  ? 'Switch to light mode'
                  : 'Switch to dark mode',
              onPressed: () {
                ref.read(themeModeProvider.notifier).toggleTheme();
              },
              icon: Icon(
                themeMode == ThemeMode.dark
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
              ),
            );
          },
        ),

        IconButton(
          onPressed: () => context.go('/profile'),
          icon: const Icon(Icons.account_circle_outlined, size: 25),
        ),

        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: IconButton(
            onPressed: () => debugPrint('Notifications Clicked'),
            icon: const Badge(
              smallSize: 8,
              backgroundColor: Color(0xFFFF5252),
              child: Icon(Icons.notifications_none_rounded, size: 25),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 0.7, color: Theme.of(context).dividerColor),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Drawer Header',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
          for (var i = 0; i < primaryDestinations.length; i++)
            ListTile(
              leading: Icon(primaryDestinations[i].icon),
              title: Text(primaryDestinations[i].label),
              onTap: () {
                Navigator.pop(context);
                _onSelect(i);
              },
            ),
        ],
      ),
    );
  }
}
