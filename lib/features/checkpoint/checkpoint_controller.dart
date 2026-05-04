import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/gamification.dart';
import '../../data/models/attempt.dart';
import '../../data/models/exercise.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../../data/repositories/srs_repository.dart';
import '../../data/srs/sm2.dart';
import '../lesson/grading.dart';
import '../lesson/lesson_state.dart' show ExerciseFeedback;
import 'checkpoint_state.dart';
import 'providers.dart';

part 'checkpoint_controller.g.dart';

/// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
/// a fresh start (Riverpod invalidates the family entry between attempts).
@riverpod
class CheckpointController extends _$CheckpointController {
  @override
  Future<CheckpointState> build(String domainSlug) =>
      ref.watch(initialCheckpointStateProvider(domainSlug).future);

  CheckpointState? get _current => state.valueOrNull;

  void setResponse(Object? response) {
    final CheckpointState? s = _current;
    if (s == null || s.feedback != null) return;
    state = AsyncData<CheckpointState>(s.copyWith(currentResponse: response));
  }

  void submit() {
    final CheckpointState? s = _current;
    if (s == null || s.feedback != null) return;
    if (_isEmpty(s.currentResponse)) return;

    final Exercise ex = s.current.exercise;
    final GradingResult result = grade(ex, s.currentResponse);
    final ExerciseAttempt attempt = ExerciseAttempt(
      id: 'cp_${DateTime.now().microsecondsSinceEpoch}_${s.index}',
      exerciseId: _idOf(ex),
      topicId: s.current.topicId,
      isCorrect: result.correct,
      timeMs: 0,
      attemptedAt: DateTime.now(),
      response: result.responseString,
    );

    state = AsyncData<CheckpointState>(
      s.copyWith(
        feedback: ExerciseFeedback(
          correct: result.correct,
          explanationMd: _explanationOf(ex),
          responseString: result.responseString,
          perBlankCorrect: result.perBlankCorrect,
        ),
        correct: s.correct + (result.correct ? 1 : 0),
        attempts: <ExerciseAttempt>[...s.attempts, attempt],
      ),
    );
  }

  Future<void> nextItem() async {
    final CheckpointState? s = _current;
    if (s == null) return;
    if (s.isLast) {
      state = AsyncData<CheckpointState>(
        s.copyWith(done: true, feedback: null),
      );
      await _persistResults(s);
      return;
    }
    state = AsyncData<CheckpointState>(
      s.copyWith(
        index: s.index + 1,
        feedback: null,
        currentResponse: null,
      ),
    );
  }

  /// Writes the checkpoint outcomes:
  ///  - All attempts to ExerciseAttempts
  ///  - Per-topic mastery delta + SRS bump driven by per-topic accuracy
  ///  - Profile XP (+25) and streak touch
  Future<void> _persistResults(CheckpointState s) async {
    try {
      final ProgressRepository progressRepo =
          ref.read(progressRepositoryProvider);
      final SrsRepository srsRepo = ref.read(srsRepositoryProvider);
      final ProfileRepository profileRepo =
          ref.read(profileRepositoryProvider);

      await progressRepo.recordAttempts(s.attempts);

      // Group attempts by topic and apply per-topic outcomes.
      final Map<String, List<ExerciseAttempt>> byTopic =
          <String, List<ExerciseAttempt>>{};
      for (final ExerciseAttempt a in s.attempts) {
        byTopic.putIfAbsent(a.topicId, () => <ExerciseAttempt>[]).add(a);
      }
      for (final MapEntry<String, List<ExerciseAttempt>> e in byTopic.entries) {
        final List<ExerciseAttempt> topicAttempts = e.value;
        final int correct =
            topicAttempts.where((ExerciseAttempt a) => a.isCorrect).length;
        final double acc =
            topicAttempts.isEmpty ? 0.0 : correct / topicAttempts.length;
        await progressRepo.applyLessonOutcome(
          topicId: e.key,
          delta: masteryDeltaFor(acc),
          correctInSession: correct,
          totalInSession: topicAttempts.length,
        );
        await srsRepo.applyOutcome(e.key, qualityFromAccuracy(acc));
      }

      await profileRepo.addXp(kXpPerCheckpoint);
      await profileRepo.touchStreak();

      ref.invalidate(currentProfileProvider);
      ref.invalidate(allProgressProvider);
      ref.invalidate(xpEarnedTodayProvider);
      ref.invalidate(activeDaysProvider);
    } catch (_) {
      // Best-effort persistence; UI already shows the summary screen.
    }
  }

  static bool _isEmpty(Object? r) {
    if (r == null) return true;
    if (r is String && r.trim().isEmpty) return true;
    if (r is List<dynamic> && r.isEmpty) return true;
    if (r is List<String> && r.every((s) => s.trim().isEmpty)) return true;
    return false;
  }

  static String _idOf(Exercise e) => switch (e) {
        ExerciseMcq() => e.id,
        ExerciseFillBlank() => e.id,
        ExerciseTypeLine() => e.id,
        ExerciseNumeric() => e.id,
      };

  static String _explanationOf(Exercise e) => switch (e) {
        ExerciseMcq() => e.explanationMd,
        ExerciseFillBlank() => e.explanationMd,
        ExerciseTypeLine() => e.explanationMd,
        ExerciseNumeric() => e.explanationMd,
      };
}
