import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../data/models/module.dart';
import '../../data/models/progress.dart';
import '../../data/repositories/progress_repository.dart';
import 'providers.dart';
import 'widgets/module_card.dart';
import 'widgets/path_node.dart';

/// Vertical list of module cards for one domain, with topic-node states
/// driven by [UserProgress.masteryLevel]:
///   • mastery >= 1 → done
///   • first not-done topic in a module → current
///   • everything after the current → locked
/// A topic with mastery 0 unlocks the next topic only after it itself
/// reaches mastery >= 1 (one full lesson at >= 0.9 accuracy or the user
/// climbs from previous failure).
class PathScreen extends ConsumerWidget {
  const PathScreen({required this.domainSlug, super.key});

  final String domainSlug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<List<Module>> modulesAsync =
        ref.watch(modulesForDomainProvider(domainSlug));
    final AsyncValue<Map<String, UserProgress>> progressAsync =
        ref.watch(allProgressProvider);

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
                'Nothing here yet — content for this domain will appear once seeded.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.inkMuted),
              ),
            ),
          );
        }
        final Map<String, UserProgress> progress =
            progressAsync.valueOrNull ?? const <String, UserProgress>{};
        return ListView.builder(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          itemCount: modules.length,
          itemBuilder: (BuildContext context, int i) {
            final Module m = modules[i];
            final List<NodeState> states = _statesFor(m, progress);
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

  /// done → all topics with mastery >= 1
  /// current → first non-done topic
  /// locked → every non-done topic after current
  List<NodeState> _statesFor(Module m, Map<String, UserProgress> progress) {
    final List<NodeState> out = <NodeState>[];
    bool currentAssigned = false;
    for (final topic in m.topics) {
      final int mastery = progress[topic.id]?.masteryLevel ?? 0;
      if (mastery >= 1) {
        out.add(NodeState.done);
      } else if (!currentAssigned) {
        out.add(NodeState.current);
        currentAssigned = true;
      } else {
        out.add(NodeState.locked);
      }
    }
    return out;
  }
}
