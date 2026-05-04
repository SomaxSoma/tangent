import 'dart:math' show Random;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/domain.dart';
import '../../data/models/exercise.dart';
import '../../data/models/module.dart';
import '../../data/models/progress.dart';
import '../../data/models/topic.dart';
import '../../data/repositories/content_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/progress_repository.dart';
import 'checkpoint_state.dart';

part 'providers.g.dart';

/// Mastery threshold a topic must reach for the domain checkpoint to
/// unlock. Each topic in the domain must be at this level or higher.
const int kCheckpointMasteryThreshold = 2;

/// Number of exercises sampled per topic for the checkpoint test. Cap to
/// the topic's exercise pool size when smaller.
const int kCheckpointExercisesPerTopic = 2;

/// True when every topic in [domainSlug] has mastery ≥ 2.
@riverpod
Future<bool> checkpointReady(Ref ref, String domainSlug) async {
  ref.watch(currentProfileProvider);
  final ContentRepository repo = ref.watch(contentRepositoryProvider);
  final Domain? domain = await repo.domainBySlug(domainSlug);
  if (domain == null) return false;

  final List<Module> modules = await repo.modulesByDomain(domain.id);
  if (modules.isEmpty) return false;
  final Map<String, UserProgress> progress =
      await ref.watch(allProgressProvider.future);

  for (final Module m in modules) {
    for (final Topic t in m.topics) {
      final UserProgress? p = progress[t.id];
      final int mastery = p?.masteryLevel ?? 0;
      if (mastery < kCheckpointMasteryThreshold) return false;
    }
  }
  return true;
}

/// Builds the initial [CheckpointState] for a domain by sampling exercises
/// per topic. Deterministic shuffle (seed = domain hash) so retaking the
/// checkpoint without progress doesn't keep generating identical orderings
/// on every rebuild during a session — but does mix order across domains.
@riverpod
Future<CheckpointState> initialCheckpointState(
    Ref ref, String domainSlug) async {
  final ContentRepository repo = ref.watch(contentRepositoryProvider);
  final Domain? domain = await repo.domainBySlug(domainSlug);
  if (domain == null) {
    throw StateError('Domain not found: $domainSlug');
  }
  final List<Module> modules = await repo.modulesByDomain(domain.id);

  final Random rng = Random(domainSlug.hashCode);
  final List<CheckpointItem> items = <CheckpointItem>[];

  for (final Module m in modules) {
    for (final Topic t in m.topics) {
      final List<Exercise> pool = List<Exercise>.from(t.exercises)
        ..shuffle(rng);
      final int take = pool.length < kCheckpointExercisesPerTopic
          ? pool.length
          : kCheckpointExercisesPerTopic;
      for (int i = 0; i < take; i++) {
        items.add(CheckpointItem(
          topicId: t.id,
          topicTitle: t.title,
          exercise: pool[i],
        ));
      }
    }
  }
  items.shuffle(rng);

  return CheckpointState(
    domainSlug: domainSlug,
    domainName: domain.name,
    items: items,
  );
}
