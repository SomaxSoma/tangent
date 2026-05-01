import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/home/home_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import 'routes.dart';

part 'app_router.g.dart';

/// Top-level router. Real routes (lesson, review, checkpoint, progress,
/// settings) are added in later phases.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => GoRouter(
      initialLocation: Routes.home,
      routes: <RouteBase>[
        GoRoute(
          path: Routes.home,
          builder: (_, _) => const HomeScreen(),
        ),
        GoRoute(
          path: Routes.onboarding,
          builder: (_, _) => const OnboardingScreen(),
        ),
      ],
    );
