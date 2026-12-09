import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_poc/core/layout/breakpoints.dart';
import 'package:responsive_poc/features/shell/models/nav_destination.dart';
import 'package:responsive_poc/features/shell/widgets/adaptive_shell_scaffold.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          for (final dest in primaryDestinations)
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: dest.path,
                  builder: (context, state) =>
                      _PlaceholderDestinationView(destination: dest),
                ),
              ],
            ),
        ],
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const _ProfilePlaceholderView(),
      ),
    ],
  );
}

class _PlaceholderDestinationView extends StatelessWidget {
  const _PlaceholderDestinationView({required this.destination});

  final NavDestination destination;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final windowClass = Breakpoints.of(context).name;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: destination.color.withValues(alpha: 0.15),
                child: Icon(
                  destination.selectedIcon,
                  size: 45,
                  color: destination.color,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                destination.label,
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text('Route: ${destination.path}', style: textTheme.bodyLarge),
              const SizedBox(height: 24),
              Card(
                color: colorScheme.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        'Device & Window Info',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Width: ${width.toStringAsFixed(0)} dp ($windowClass)',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfilePlaceholderView extends StatelessWidget {
  const _ProfilePlaceholderView();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(child: Text('Profile View', style: textTheme.headlineSmall)),
    );
  }
}
