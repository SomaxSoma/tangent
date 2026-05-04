import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/routes.dart';
import '../../data/models/profile.dart';
import '../../data/repositories/profile_repository.dart';
import 'path_screen.dart';
import 'providers.dart';
import 'widgets/domain_tab_bar.dart';
import 'widgets/streak_header.dart';

/// Static catalog of domain → display label. Order matches preferred
/// presentation order in the tab bar; only slugs the user selected during
/// onboarding actually show up.
const Map<String, String> _domainLabels = <String, String>{
  'pandas': 'Pandas',
  'matplotlib': 'Matplotlib',
  'linear_algebra': 'Linear Algebra',
  'differential_calculus': 'Differential Calculus',
};

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<UserProfile?> profileAsync =
        ref.watch(currentProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: profileAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (Object e, _) => Center(
            child: Text('$e',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.error)),
          ),
          data: (UserProfile? profile) {
            // The router redirect should keep us out of here when the
            // profile is null, but be defensive.
            if (profile == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return _HomeBody(profile: profile);
          },
        ),
      ),
    );
  }
}

class _HomeBody extends ConsumerWidget {
  const _HomeBody({required this.profile});
  final UserProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final String currentSlug = ref.watch(currentDomainSlugProvider);

    final List<DomainTab> tabs = <DomainTab>[
      for (final MapEntry<String, String> e in _domainLabels.entries)
        if (profile.selectedDomainSlugs.contains(e.key))
          DomainTab(slug: e.key, label: e.value),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text('Tangent',
                    style: theme.textTheme.displayMedium),
              ),
              IconButton(
                onPressed: () => context.push(Routes.settings),
                icon: const Icon(Icons.settings_outlined),
                tooltip: 'Settings',
              ),
            ],
          ),
        ),
        StreakHeader(
          streakDays: profile.currentStreak,
          xpToday: 0, // session-window XP arrives in Phase 5.B
          dailyGoalLessons: profile.dailyGoalLessons,
          lessonsToday: 0,
        ),
        const SizedBox(height: 4),
        DomainTabBar(
          tabs: tabs,
          selected: tabs.any((DomainTab t) => t.slug == currentSlug)
              ? currentSlug
              : (tabs.isNotEmpty ? tabs.first.slug : currentSlug),
          onChanged: (String slug) =>
              ref.read(currentDomainSlugProvider.notifier).set(slug),
        ),
        const SizedBox(height: 8),
        Expanded(child: PathScreen(domainSlug: currentSlug)),
      ],
    );
  }
}
