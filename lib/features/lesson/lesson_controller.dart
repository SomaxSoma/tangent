import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/gamification.dart';
import '../../data/models/attempt.dart';
import '../../data/models/exercise.dart';
import '../../data/models/topic.dart';
import '../../data/repositories/content_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/progress_repository.dart';
import '../../data/repositories/srs_repository.dart';
import '../../data/srs/sm2.dart';
import 'grading.dart';
import 'lesson_state.dart';

part 'lesson_controller.g.dart';

/// Per-topic lesson session. Family-keyed by topicId so each topic has
/// independent state — moving between lessons doesn't lose progress on a
/// half-finished one within the same app run.
@riverpod
class LessonController extends _$LessonController {
  @override
  Future<LessonState> build(String topicId) async {
    final Topic? topic =
        await ref.watch(contentRepositoryProvider).topicById(topicId);
    if (topic == null) {
      throw StateError('Topic not found: $topicId');
    }
    return LessonState(topic: topic);
  }

  LessonState? get _current => state.valueOrNull;

  void advanceStage() {
    final LessonState? s = _current;
    if (s == null) return;
    final LessonStage next = switch (s.stage) {
      LessonStage.concept => LessonStage.walkthrough,
      LessonStage.walkthrough => LessonStage.practice,
      LessonStage.practice => LessonStage.done,
      LessonStage.done => LessonStage.done,
    };
    state = AsyncData<LessonState>(s.copyWith(stage: next));
  }

  void setResponse(Object? response) {
    final LessonState? s = _current;
    if (s == null || s.feedback != null) return;
    state = AsyncData<LessonState>(s.copyWith(currentResponse: response));
  }

  /// Grades the current exercise against [LessonState.currentResponse],
  /// stores the feedback, and appends an [ExerciseAttempt] to the session
  /// log. No-op if there's no response or already graded.
  void submit() {
    final LessonState? s = _current;
    if (s == null || s.feedback != null) return;
    if (_isEmpty(s.currentResponse)) return;

    final Exercise ex = s.currentExercise;
    final GradingResult result = grade(ex, s.currentResponse);
    final ExerciseAttempt attempt = ExerciseAttempt(
      id: 'a_${DateTime.now().microsecondsSinceEpoch}_${s.exerciseIndex}',
      exerciseId: _idOf(ex),
      topicId: s.topic.id,
      isCorrect: result.correct,
      timeMs: 0,
      attemptedAt: DateTime.now(),
      response: result.responseString,
    );

    state = AsyncData<LessonState>(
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

  /// Dismisses feedback and moves to the next exercise — or transitions to
  /// the [LessonStage.done] terminal stage when on the last one. When done,
  /// flushes attempts + progress + SRS + XP/streak in the background.
  Future<void> nextExercise() async {
    final LessonState? s = _current;
    if (s == null) return;

    if (s.isLastExercise) {
      // Show the done view immediately; persist after.
      state = AsyncData<LessonState>(
        s.copyWith(stage: LessonStage.done, feedback: null),
      );
      await _persistResults(s);
      return;
    }

    state = AsyncData<LessonState>(
      s.copyWith(
        exerciseIndex: s.exerciseIndex + 1,
        feedback: null,
        currentResponse: null,
      ),
    );
  }

  /// Flushes the session's outcomes to disk: attempts, progress (mastery
  /// + counters), SRS schedule, profile XP and streak. Errors are swallowed
  /// for MVP — the session UI is already in the done state by this point.
  Future<void> _persistResults(LessonState s) async {
    try {
      final ProgressRepository progressRepo =
          ref.read(progressRepositoryProvider);
      final SrsRepository srsRepo = ref.read(srsRepositoryProvider);
      final ProfileRepository profileRepo =
          ref.read(profileRepositoryProvider);

      await progressRepo.recordAttempts(s.attempts);

      final double accuracy = s.total == 0 ? 0.0 : s.correct / s.total;
      final int sessionCorrect =
          s.attempts.where((ExerciseAttempt a) => a.isCorrect).length;

      await progressRepo.applyLessonOutcome(
        topicId: s.topic.id,
        delta: masteryDeltaFor(accuracy),
        correctInSession: sessionCorrect,
        totalInSession: s.attempts.length,
      );

      await srsRepo.applyOutcome(s.topic.id, qualityFromAccuracy(accuracy));

      await profileRepo.addXp(kXpPerLesson);
      await profileRepo.touchStreak();

      ref.invalidate(currentProfileProvider);
      ref.invalidate(allProgressProvider);
      ref.invalidate(xpEarnedTodayProvider);
      ref.invalidate(activeDaysProvider);
    } catch (_) {
      // Best-effort persistence; the user-facing flow has already advanced.
      // A real telemetry hook would log this in Phase 6.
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
