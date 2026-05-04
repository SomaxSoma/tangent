import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/exercise.dart';
import '../../data/models/topic.dart';
import '../../data/repositories/content_repository.dart';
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

  /// Grades the current exercise against [LessonState.currentResponse] and
  /// stores the feedback. No-op if there's no response or if already graded.
  void submit() {
    final LessonState? s = _current;
    if (s == null || s.feedback != null) return;
    if (_isEmpty(s.currentResponse)) return;

    final Exercise ex = s.currentExercise;
    final GradingResult result = grade(ex, s.currentResponse);
    state = AsyncData<LessonState>(
      s.copyWith(
        feedback: ExerciseFeedback(
          correct: result.correct,
          explanationMd: _explanationOf(ex),
          responseString: result.responseString,
          perBlankCorrect: result.perBlankCorrect,
        ),
        correct: s.correct + (result.correct ? 1 : 0),
      ),
    );
  }

  /// Dismisses feedback and moves to the next exercise — or transitions to
  /// the [LessonStage.done] terminal stage when on the last one.
  void nextExercise() {
    final LessonState? s = _current;
    if (s == null) return;
    if (s.isLastExercise) {
      state = AsyncData<LessonState>(
        s.copyWith(stage: LessonStage.done, feedback: null),
      );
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

  static bool _isEmpty(Object? r) {
    if (r == null) return true;
    if (r is String && r.trim().isEmpty) return true;
    if (r is List<dynamic> && r.isEmpty) return true;
    if (r is List<String> && r.every((s) => s.trim().isEmpty)) return true;
    return false;
  }

  static String _explanationOf(Exercise e) => switch (e) {
        ExerciseMcq() => e.explanationMd,
        ExerciseFillBlank() => e.explanationMd,
        ExerciseTypeLine() => e.explanationMd,
        ExerciseNumeric() => e.explanationMd,
      };
}
