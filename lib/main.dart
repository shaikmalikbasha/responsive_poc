import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const NavigationBarPlayground());
}

class NavigationBarPlayground extends StatelessWidget {
  const NavigationBarPlayground({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NavigationBar Playground',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const NavigationHome(),
    );
  }
}

class NavigationHome extends StatefulWidget {
  const NavigationHome({super.key});

  @override
  State<NavigationHome> createState() => _NavigationHomeState();
}

class _NavigationHomeState extends State<NavigationHome> {
  int selectedIndex = 0;

  final List<NavigationItem> items = [
    NavigationItem(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      color: Colors.deepPurple,
    ),
    NavigationItem(
      label: 'Explore',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore,
      color: Colors.blue,
    ),
    NavigationItem(
      label: 'Favorites',
      icon: Icons.favorite_border,
      selectedIcon: Icons.favorite,
      color: Colors.pink,
    ),
    NavigationItem(
      label: 'Messages',
      icon: Icons.message_outlined,
      selectedIcon: Icons.message,
      color: Colors.teal,
    ),
    NavigationItem(
      label: 'Profile',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      color: Colors.orange,
    ),
  ];

  final List<String> descriptions = [
    'Welcome to your home dashboard.',
    'Discover something new every day.',
    'Your favorite items are collected here.',
    'Stay connected with your conversations.',
    'Manage your personal profile.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: 8,

        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                debugPrint("Drawer Pulled");
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(
                Icons.menu_rounded,
                size: 25,
                color: Color(0xFF29243D),
              ),
              tooltip: 'Menu',
            );
          },
        ),

        title: const Text(
          'NavigationBar',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: Color(0xFF29243D),
            letterSpacing: -0.5,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              debugPrint("Profile Clicked");
            },
            icon: const Icon(
              Icons.account_circle_outlined,
              size: 25,
              color: Color(0xFF51476D),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: () {
                debugPrint("Notifications Clicked");
              },
              icon: Badge(
                smallSize: 8,
                backgroundColor: const Color(0xFFFF5252),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  size: 25,
                  color: Color(0xFF51476D),
                ),
              ),
            ),
          ),
        ],

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 0.7, color: const Color(0xFFEDEAF2)),
        ),
      ),

      drawer: Drawer(
        // Add a ListView to the drawer. This ensures the user can scroll
        // through the options in the drawer if there isn't enough vertical
        // space to fit everything.
        child: ListView(
          // Important: Remove any padding from the ListView.
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Drawer Header'),
            ),
            ListTile(
              title: const Text('Item 1'),
              onTap: () {
                // Update the state of the app.
                // ...
              },
            ),
            ListTile(
              title: const Text('Item 2'),
              onTap: () {
                // Update the state of the app.
                // ...
              },
            ),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final isDesktop = width >= 1000;
          final isTablet = width >= 600 && width < 1000;

          return Row(
            children: [
              if (isDesktop)
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => selectedIndex = index);
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: items.map((item) {
                    return NavigationRailDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.selectedIcon),
                      label: Text(item.label),
                    );
                  }).toList(),
                ),

              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 45,
                            backgroundColor: items[selectedIndex].color
                                .withOpacity(0.15),
                            child: Icon(
                              items[selectedIndex].selectedIcon,
                              size: 45,
                              color: items[selectedIndex].color,
                            ),
                          ),
                          const SizedBox(height: 24),

                          Text(
                            items[selectedIndex].label,
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            descriptions[selectedIndex],
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),

                          const SizedBox(height: 32),

                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                children: [
                                  const Text(
                                    'Device Information',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  _infoRow(
                                    'Screen Width',
                                    '${width.toStringAsFixed(0)} px',
                                  ),
                                  _infoRow(
                                    'Device Layout',
                                    isDesktop
                                        ? 'Desktop'
                                        : isTablet
                                        ? 'Tablet'
                                        : 'Mobile',
                                  ),
                                  _infoRow(
                                    'Navigation Items',
                                    '${items.length}',
                                  ),
                                  _infoRow('Selected Index', '$selectedIndex'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar: MediaQuery.of(context).size.width >= 1000
          ? null
          : NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: (index) {
                setState(() => selectedIndex = index);
              },
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              height: 75,
              destinations: items.map((item) {
                return NavigationDestination(
                  icon: Icon(item.icon),
                  selectedIcon: Icon(item.selectedIcon),
                  label: item.label,
                );
              }).toList(),
            ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class NavigationItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Color color;

  NavigationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.color,
  });
}
