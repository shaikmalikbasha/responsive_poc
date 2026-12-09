import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_poc/core/layout/breakpoints.dart';
import 'package:responsive_poc/core/theme/theme_provider.dart';
import 'package:responsive_poc/features/shell/models/nav_destination.dart';
import 'package:responsive_poc/features/shell/widgets/portal_app_bar.dart';

class AdaptiveShellScaffold extends StatelessWidget {
  const AdaptiveShellScaffold({
    required this.navigationShell,
    this.onNotificationsPressed,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final VoidCallback? onNotificationsPressed;

  void _onSelect(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final windowClass = Breakpoints.of(context);
    final useRail = Breakpoints.isExpandedOrWider(context);
    final isExtendedRail = Breakpoints.isAtLeast(
      context,
      WindowSizeClass.large,
    );
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      appBar: PortalAppBar(
        navbarLinks: topNavbarLinks,
        showDrawerButton: !useRail,
        onNotificationsPressed: onNotificationsPressed,
      ),
      drawer: useRail ? null : _buildDrawer(context, currentIndex),
      body: Row(
        children: [
          if (useRail) ...[
            NavigationRail(
              selectedIndex: currentIndex,
              extended: isExtendedRail,
              onDestinationSelected: _onSelect,
              labelType: isExtendedRail
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              destinations: [
                for (final item in primaryDestinations)
                  NavigationRailDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: Text(item.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1, thickness: 1),
          ],
          Expanded(child: navigationShell),
        ],
      ),
      bottomNavigationBar: switch (windowClass) {
        WindowSizeClass.compact || WindowSizeClass.medium => NavigationBar(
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
        WindowSizeClass.expanded ||
        WindowSizeClass.large ||
        WindowSizeClass.extraLarge => null,
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context, {
    required bool showDrawerButton,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      automaticallyImplyLeading: false,
      leading: showDrawerButton
          ? Builder(
              builder: (innerContext) => IconButton(
                onPressed: () => Scaffold.of(innerContext).openDrawer(),
                icon: const Icon(Icons.menu_rounded, size: 24),
                tooltip: 'Open navigation menu',
              ),
            )
          : null,
      title: const Text(
        'Management Portal',
        style: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        textAlign: TextAlign.center,
      ),
      actions: [
        Consumer(
          builder: (context, ref, _) {
            final themeMode = ref.watch(themeModeProvider);
            final isDark = themeMode == ThemeMode.dark;

            return IconButton(
              tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
              onPressed: () =>
                  ref.read(themeModeProvider.notifier).toggleTheme(),
              icon: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              ),
            );
          },
        ),
        IconButton(
          tooltip: 'Profile',
          onPressed: () => context.go('/profile'),
          icon: const Icon(Icons.account_circle_outlined, size: 24),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            tooltip: 'Notifications',
            onPressed:
                onNotificationsPressed ??
                () => debugPrint('Notifications Clicked'),
            icon: Badge(
              smallSize: 8,
              backgroundColor: colorScheme.error,
              child: const Icon(Icons.notifications_none_rounded, size: 24),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(
          height: 1,
          thickness: 1,
          color: Theme.of(context).dividerColor,
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, int currentIndex) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: colorScheme.primary),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'Management Portal',
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          for (var i = 0; i < primaryDestinations.length; i++)
            ListTile(
              selected: i == currentIndex,
              leading: Icon(
                i == currentIndex
                    ? primaryDestinations[i].selectedIcon
                    : primaryDestinations[i].icon,
              ),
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
