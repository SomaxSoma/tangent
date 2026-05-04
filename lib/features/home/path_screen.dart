import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../data/models/module.dart';
import '../../data/models/progress.dart';
import '../../data/repositories/progress_repository.dart';
import '../checkpoint/providers.dart';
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
          itemCount: modules.length + 1,
          itemBuilder: (BuildContext context, int i) {
            if (i == modules.length) {
              return _CheckpointTile(domainSlug: domainSlug);
            }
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

/// Per-domain checkpoint card at the foot of the path. Locked until every
/// topic in the domain reaches mastery >= 2; ready state offers a CTA
/// that pushes to the [CheckpointScreen].
class _CheckpointTile extends ConsumerWidget {
  const _CheckpointTile({required this.domainSlug});
  final String domainSlug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<bool> readyAsync =
        ref.watch(checkpointReadyProvider(domainSlug));
    final bool ready = readyAsync.valueOrNull ?? false;

    final Color border = ready ? theme.colorScheme.primary : theme.dividerColor;
    final Color bg = ready ? theme.accentSoft : theme.codeBg;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: border, width: ready ? 2 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                ready ? Icons.shield_rounded : Icons.shield_outlined,
                color: ready ? theme.colorScheme.primary : theme.inkMuted,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text('Checkpoint', style: theme.textTheme.headlineSmall),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            ready
                ? 'Mixed test of every topic in this domain. Pass it and the next domain feels earned.'
                : 'Reach mastery 2 on every topic in this domain to unlock.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.inkMuted),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: ready
                  ? () => context.push('/checkpoint/$domainSlug')
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                disabledBackgroundColor: theme.dividerColor,
                disabledForegroundColor: theme.inkMuted,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(ready ? 'Take checkpoint' : 'Locked'),
            ),
          ),
        ],
      ),
    );
  }
}
