import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/profile.dart';
import '../../data/repositories/profile_repository.dart';

part 'providers.g.dart';

/// Skill level a learner self-reports per domain. Maps to JSON strings
/// (`'beginner' | 'intermediate' | 'advanced'`) on persistence.
enum SkillLevel { beginner, intermediate, advanced }

extension SkillLevelX on SkillLevel {
  String get label => switch (this) {
        SkillLevel.beginner => 'Beginner',
        SkillLevel.intermediate => 'Intermediate',
        SkillLevel.advanced => 'Advanced',
      };
}

/// In-memory state of the Onboarding flow. Persists to [UserProfile] only
/// when the user taps "Start learning" on the final step.
class OnboardingFormState {
  const OnboardingFormState({
    this.selected = const <String>{},
    this.levels = const <String, SkillLevel>{},
  });
  final Set<String> selected;
  final Map<String, SkillLevel> levels;

  bool get canContinue => selected.isNotEmpty;

  OnboardingFormState copyWith({
    Set<String>? selected,
    Map<String, SkillLevel>? levels,
  }) =>
      OnboardingFormState(
        selected: selected ?? this.selected,
        levels: levels ?? this.levels,
      );
}

@riverpod
class OnboardingForm extends _$OnboardingForm {
  @override
  OnboardingFormState build() => const OnboardingFormState();

  void toggleDomain(String slug) {
    final Set<String> next = Set<String>.from(state.selected);
    if (!next.add(slug)) next.remove(slug);
    final Map<String, SkillLevel> nextLevels =
        Map<String, SkillLevel>.from(state.levels);
    if (next.contains(slug)) {
      nextLevels.putIfAbsent(slug, () => SkillLevel.intermediate);
    } else {
      nextLevels.remove(slug);
    }
    state = state.copyWith(selected: next, levels: nextLevels);
  }

  void setLevel(String slug, SkillLevel level) {
    final Map<String, SkillLevel> next =
        Map<String, SkillLevel>.from(state.levels);
    next[slug] = level;
    state = state.copyWith(levels: next);
  }

  /// Persists the form to a fresh [UserProfile] row and forces downstream
  /// providers to re-read. Uses the notifier's own `ref` — caller doesn't
  /// pass anything.
  Future<void> finish() async {
    final DateTime now = DateTime.now();
    final UserProfile profile = UserProfile(
      createdAt: now,
      seededAt: now,
      selectedDomainSlugs: state.selected.toList(growable: false)..sort(),
      skillLevels: <String, String>{
        for (final MapEntry<String, SkillLevel> e in state.levels.entries)
          e.key: e.value.name,
      },
    );
    await ref.read(profileRepositoryProvider).upsert(profile);
    ref.invalidate(currentProfileProvider);
  }
}
