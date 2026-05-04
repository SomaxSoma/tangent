import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/profile.dart';
import '../../data/repositories/profile_repository.dart';
import '../../features/checkpoint/checkpoint_screen.dart';
import '../../features/home/home_shell.dart';
import '../../features/lesson/lesson_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import 'routes.dart';

part 'app_router.g.dart';

/// Notifies go_router to re-run [GoRouter.redirect] whenever the current
/// profile state changes (loading -> data, null -> created, etc.).
class _ProfileRefreshNotifier extends ChangeNotifier {
  _ProfileRefreshNotifier(this._ref) {
    _ref.listen<AsyncValue<UserProfile?>>(
      currentProfileProvider,
      (_, _) => notifyListeners(),
    );
  }
  // ignore: unused_field
  final Ref _ref;
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final _ProfileRefreshNotifier notifier = _ProfileRefreshNotifier(ref);

  return GoRouter(
    initialLocation: Routes.home,
    refreshListenable: notifier,
    redirect: (context, state) {
      final AsyncValue<UserProfile?> snapshot =
          ref.read(currentProfileProvider);
      // While loading, hold the user wherever they are — typically the
      // initial route (home) renders a loader since its data depends on
      // the same chain.
      if (snapshot.isLoading) return null;

      final UserProfile? profile = snapshot.valueOrNull;
      final bool atOnboarding =
          state.matchedLocation == Routes.onboarding;

      if (profile == null && !atOnboarding) return Routes.onboarding;
      if (profile != null && atOnboarding) return Routes.home;
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: Routes.home,
        builder: (_, _) => const HomeShell(),
      ),
      GoRoute(
        path: Routes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.lesson,
        builder: (BuildContext _, GoRouterState state) => LessonScreen(
          topicId: state.pathParameters['topicId'] ?? '',
        ),
      ),
      GoRoute(
        path: Routes.checkpoint,
        builder: (BuildContext _, GoRouterState state) => CheckpointScreen(
          domainSlug: state.pathParameters['domainSlug'] ?? '',
        ),
      ),
    ],
  );
}
