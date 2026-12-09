import 'package:material_ui/material_ui.dart';

class NavDestination {
  const NavDestination({
    required this.path,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.color,
  });

  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Color color;
}

class NavBarLink {
  const NavBarLink({required this.label, required this.route, this.icon});

  final String label;
  final String route;
  final IconData? icon;
}

const primaryDestinations = <NavDestination>[
  NavDestination(
    path: '/home',
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    color: Colors.deepPurple,
  ),
  NavDestination(
    path: '/explore',
    label: 'Explore',
    icon: Icons.explore_outlined,
    selectedIcon: Icons.explore,
    color: Colors.blue,
  ),
  NavDestination(
    path: '/favorites',
    label: 'Favorites',
    icon: Icons.favorite_border,
    selectedIcon: Icons.favorite,
    color: Colors.pink,
  ),
  NavDestination(
    path: '/messages',
    label: 'Messages',
    icon: Icons.message_outlined,
    selectedIcon: Icons.message,
    color: Colors.teal,
  ),
  NavDestination(
    path: '/profile',
    label: 'Profile',
    icon: Icons.person_outline,
    selectedIcon: Icons.person,
    color: Colors.orange,
  ),
];

const List<NavBarLink> topNavbarLinks = [
  NavBarLink(
    label: 'Reports',
    route: '/reports',
    icon: Icons.bar_chart_rounded,
  ),
  NavBarLink(
    label: 'Settings',
    route: '/settings',
    icon: Icons.settings_outlined,
  ),
  NavBarLink(
    label: 'AboutUs',
    route: '/about-us',
    icon: Icons.settings_outlined,
  ),
];
