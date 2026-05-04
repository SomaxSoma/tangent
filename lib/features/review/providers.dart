import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/topic.dart';
import '../../data/repositories/content_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/srs_repository.dart';

part 'providers.g.dart';

/// Topics whose SRS schedule is due now (or never scheduled — i.e. brand
/// new after first study). Up to 10 surfaced; tapping one opens its
/// lesson player. Provider re-fetches when [currentProfileProvider] is
/// invalidated by lesson completion.
@riverpod
Future<List<Topic>> dueReviewTopics(Ref ref) async {
  ref.watch(currentProfileProvider);
  final List<String> ids =
      await ref.watch(srsRepositoryProvider).dueTopicIds(limit: 10);
  if (ids.isEmpty) return const <Topic>[];

  final ContentRepository repo = ref.watch(contentRepositoryProvider);
  final List<Topic> out = <Topic>[];
  for (final String id in ids) {
    final Topic? t = await repo.topicById(id);
    if (t != null) out.add(t);
  }
  return out;
}
