import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../data/models/module.dart';
import 'providers.dart';
import 'widgets/module_card.dart';
import 'widgets/path_node.dart';

/// Vertical list of module cards for one domain. For Phase 3 the lock
/// rule is simple — first topic of every module is `current`, rest are
/// `locked`. Phase 5 will replace this with real progress lookups.
class PathScreen extends ConsumerWidget {
  const PathScreen({required this.domainSlug, super.key});

  final String domainSlug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Module>> modulesAsync =
        ref.watch(modulesForDomainProvider(domainSlug));
    final ThemeData theme = Theme.of(context);

    return modulesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (Object e, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text('Failed to load: $e',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.error)),
        ),
      ),
      data: (List<Module> modules) {
        if (modules.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Nothing here yet — content for this domain will appear once it is seeded.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.inkMuted),
              ),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          itemCount: modules.length,
          itemBuilder: (BuildContext context, int i) {
            final Module m = modules[i];
            final List<NodeState> states = _nodeStatesFor(m);
            return ModuleCard(
              module: m,
              nodeStates: states,
              onTopicTap: (String topicId) =>
                  context.push('/lesson/$topicId'),
            );
          },
        );
      },
    );
  }

  /// First topic of every module is `current`; the rest are `locked`.
  /// Real mastery-driven states arrive in Phase 5.
  List<NodeState> _nodeStatesFor(Module m) {
    return List<NodeState>.generate(
      m.topics.length,
      (int i) => i == 0 ? NodeState.current : NodeState.locked,
    );
  }
}
