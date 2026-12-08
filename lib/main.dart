import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_poc/core/router/app_router.dart';
import 'package:responsive_poc/core/theme/app_theme.dart';
import 'package:responsive_poc/core/theme/theme_provider.dart';

void main() {
  runApp(const ProviderScope(child: ManagementApp()));
}

class ManagementApp extends ConsumerWidget {
  const ManagementApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Management Portal',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
