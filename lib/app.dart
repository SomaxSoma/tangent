import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/routing/app_router.dart';
import 'core/theme/theme.dart';
import 'core/theme/theme_controller.dart';

class TangentApp extends ConsumerWidget {
  const TangentApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final mode = ref.watch(themeControllerProvider).valueOrNull ??
        AppThemeMode.system;

    return MaterialApp.router(
      title: 'Tangent',
      debugShowCheckedModeBanner: false,
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: toThemeMode(mode),
      routerConfig: router,
    );
  }
}
