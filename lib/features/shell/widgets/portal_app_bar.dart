import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_poc/core/layout/breakpoints.dart';
import 'package:responsive_poc/core/theme/theme_provider.dart';
import 'package:responsive_poc/features/shell/models/nav_destination.dart';

class PortalAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PortalAppBar({
    this.title = 'Management Portal',
    this.navbarLinks = const [],
    this.showDrawerButton = false,
    this.onDrawerPressed,
    this.onNotificationsPressed,
    this.leading,
    super.key,
  });

  final String title;
  final List<NavBarLink> navbarLinks;
  final bool showDrawerButton;
  final VoidCallback? onDrawerPressed;
  final VoidCallback? onNotificationsPressed;
  final Widget? leading;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  Widget? _resolveLeading(BuildContext context) {
    if (leading != null) return leading;

    if (showDrawerButton) {
      return Builder(
        builder: (innerContext) => IconButton(
          onPressed:
              onDrawerPressed ?? () => Scaffold.of(innerContext).openDrawer(),
          icon: const Icon(Icons.menu_rounded, size: 24),
          tooltip: 'Open navigation menu',
        ),
      );
    }

    return IconButton(
      tooltip: context.canPop() ? 'Go back' : 'Go to home',
      onPressed: () {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/home');
        }
      },
      icon: Icon(
        context.canPop() ? Icons.arrow_back_rounded : Icons.home_outlined,
        size: 24,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final showLinksInline = Breakpoints.isMediumOrWider(context);
    final currentLocation = GoRouterState.of(context).matchedLocation;

    return AppBar(
      automaticallyImplyLeading: false,
      leading: _resolveLeading(context),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
          ),
          if (showLinksInline && navbarLinks.isNotEmpty) ...[
            const SizedBox(width: 24),
            Flexible(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final link in navbarLinks)
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: _NavbarLinkButton(
                          link: link,
                          isActive: currentLocation == link.route,
                          onPressed: () => context.go(link.route),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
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
}

class _NavbarLinkButton extends StatelessWidget {
  const _NavbarLinkButton({
    required this.link,
    required this.isActive,
    required this.onPressed,
  });

  final NavBarLink link;
  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: isActive
            ? colorScheme.primary
            : colorScheme.onSurfaceVariant,
        backgroundColor: isActive
            ? colorScheme.primaryContainer.withValues(alpha: 0.45)
            : null,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (link.icon != null) ...[
            Icon(link.icon, size: 18),
            const SizedBox(width: 6),
          ],
          Text(
            link.label,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
