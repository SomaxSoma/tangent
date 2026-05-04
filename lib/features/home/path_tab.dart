import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/profile.dart';
import '../../data/repositories/profile_repository.dart';
import 'path_screen.dart';
import 'providers.dart';
import 'widgets/domain_tab_bar.dart';
import 'widgets/streak_header.dart';

/// Default order for the four domains in the tab bar. Only the slugs the
/// user selected during onboarding actually render.
const Map<String, String> _domainLabels = <String, String>{
  'pandas': 'Pandas',
  'matplotlib': 'Matplotlib',
  'linear_algebra': 'Linear Algebra',
  'differential_calculus': 'Differential Calculus',
};

/// Path tab — title, streak header, domain tabs, vertical path of modules.
/// Replaces the old HomeScreen (which became the shell). No gear icon —
/// Settings is its own tab in HomeShell.
class PathTab extends ConsumerWidget {
  const PathTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<UserProfile?> profileAsync =
        ref.watch(currentProfileProvider);

    return SafeArea(
      child: profileAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object e, _) => Center(
          child: Text('$e',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.error)),
        ),
        data: (UserProfile? profile) {
          if (profile == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return _PathBody(profile: profile);
        },
      ),
    );
  }
}

class _PathBody extends ConsumerWidget {
  const _PathBody({required this.profile});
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
          child: Text('Tangent', style: theme.textTheme.displayMedium),
        ),
        const StreakHeader(),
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
