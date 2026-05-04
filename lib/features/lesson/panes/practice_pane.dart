import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/exercise.dart';
import '../../../shared/widgets/feedback_strip.dart';
import '../../../shared/widgets/progress_dots.dart';
import '../exercises/fill_blank_widget.dart';
import '../exercises/mcq_widget.dart';
import '../exercises/numeric_widget.dart';
import '../exercises/type_line_widget.dart';
import '../lesson_controller.dart';
import '../lesson_state.dart';

/// Third pane: the exercise carousel. The bottom Submit/Continue button
/// lives in the [LessonScreen]'s scaffold bar — this pane just renders the
/// current exercise + (post-submit) the feedback strip.
class PracticePane extends ConsumerWidget {
  const PracticePane({required this.topicId, super.key});
  final String topicId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<LessonState> async =
        ref.watch(lessonControllerProvider(topicId));

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (Object e, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text('Failed: $e',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.error)),
        ),
      ),
      data: (LessonState s) {
        final Exercise ex = s.currentExercise;
        // Force a fresh Animate instance every time the user lands on a
        // wrong answer — that re-runs the shake. Index alone isn't enough
        // because the user can resubmit on the same index.
        final bool wrong = s.feedback != null && !s.feedback!.correct;
        Widget child = _renderExercise(ref, ex, s);
        if (wrong) {
          child = child
              .animate(
                key: ValueKey<String>(
                    'shake-${s.exerciseIndex}-${s.attempts.length}'),
              )
              .shake(hz: 4, offset: const Offset(6, 0), duration: 320.ms);
        }
        return Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child:
                  ProgressDots(current: s.exerciseIndex, total: s.total),
            ),
            Expanded(child: child),
            if (s.feedback != null)
              FeedbackStrip(
                correct: s.feedback!.correct,
                explanationMd: s.feedback!.explanationMd,
              ),
          ],
        );
      },
    );
  }

  Widget _renderExercise(WidgetRef ref, Exercise ex, LessonState s) {
    final LessonController c =
        ref.read(lessonControllerProvider(topicId).notifier);
    return switch (ex) {
      ExerciseMcq() => McqWidget(
          exercise: ex,
          selected: (s.currentResponse as List<int>?) ?? const <int>[],
          graded: s.feedback != null,
          onChanged: (List<int> picks) => c.setResponse(picks),
        ),
      ExerciseFillBlank() => FillBlankWidget(
          exercise: ex,
          values: (s.currentResponse as List<String>?) ??
              List<String>.filled(ex.blanks.length, ''),
          graded: s.feedback != null,
          perBlankCorrect: s.feedback?.perBlankCorrect ?? const <bool>[],
          onChanged: (List<String> v) => c.setResponse(v),
        ),
      ExerciseTypeLine() => TypeLineWidget(
          exercise: ex,
          value: (s.currentResponse as String?) ?? '',
          graded: s.feedback != null,
          lastCorrect: s.feedback?.correct,
          onChanged: (String v) => c.setResponse(v),
        ),
      ExerciseNumeric() => NumericWidget(
          exercise: ex,
          value: (s.currentResponse as String?) ?? '',
          graded: s.feedback != null,
          lastCorrect: s.feedback?.correct,
          onChanged: (String v) => c.setResponse(v),
        ),
    };
  }
}
