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
    ],
  );
}

class _PlaceholderDestinationView extends StatelessWidget {
  const _PlaceholderDestinationView({required this.destination});

  final NavDestination destination;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final windowClass = Breakpoints.windowClassOf(context).name;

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
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'Route: ${destination.path}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'Device & Window Info',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Width: ${width.toStringAsFixed(0)} px ($windowClass)',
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
