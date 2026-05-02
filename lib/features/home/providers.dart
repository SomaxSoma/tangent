import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/module.dart';
import '../../data/repositories/content_repository.dart';
import '../../data/repositories/profile_repository.dart';

part 'providers.g.dart';

/// Slug of the domain whose path is currently visible on Home. Defaults to
/// the first slug in [UserProfile.selectedDomainSlugs].
@riverpod
class CurrentDomainSlug extends _$CurrentDomainSlug {
  @override
  String build() {
    final profile = ref.watch(currentProfileProvider).valueOrNull;
    final slugs = profile?.selectedDomainSlugs ?? const <String>[];
    return slugs.isEmpty ? 'pandas' : slugs.first;
  }

  void set(String slug) => state = slug;
}

/// Modules + topics + exercises for one domain, keyed by slug. Family
/// provider so different tabs cache independently.
@riverpod
Future<List<Module>> modulesForDomain(Ref ref, String domainSlug) async {
  final repo = ref.watch(contentRepositoryProvider);
  final domain = await repo.domainBySlug(domainSlug);
  if (domain == null) return const <Module>[];
  return repo.modulesByDomain(domain.id);
}
