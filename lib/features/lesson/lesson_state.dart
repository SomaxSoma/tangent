import '../../data/models/attempt.dart';
import '../../data/models/exercise.dart';
import '../../data/models/topic.dart';

/// Three live stages of a lesson + the `done` terminal stage, after the last
/// exercise's feedback has been dismissed.
enum LessonStage { concept, walkthrough, practice, done }

class ExerciseFeedback {
  const ExerciseFeedback({
    required this.correct,
    required this.explanationMd,
    required this.responseString,
    this.perBlankCorrect = const <bool>[],
  });

  final bool correct;
  final String explanationMd;
  final String responseString;
  final List<bool> perBlankCorrect;
}

class LessonState {
  const LessonState({
    required this.topic,
    this.stage = LessonStage.concept,
    this.exerciseIndex = 0,
    this.currentResponse,
    this.feedback,
    this.correct = 0,
    this.attempts = const <ExerciseAttempt>[],
  });

  final Topic topic;
  final LessonStage stage;
  final int exerciseIndex;

  /// Current input the user has entered for the active exercise but not yet
  /// submitted. Cleared on advance to next exercise.
  final Object? currentResponse;

  /// Non-null after the user submits the active exercise, until they tap
  /// "Continue" to move on.
  final ExerciseFeedback? feedback;

  /// Running count of correct answers in this lesson session.
  final int correct;

  /// Per-exercise attempts captured during this session. Persisted as a
  /// batch when the lesson transitions to [LessonStage.done].
  final List<ExerciseAttempt> attempts;

  Exercise get currentExercise => topic.exercises[exerciseIndex];
  int get total => topic.exercises.length;
  bool get isLastExercise => exerciseIndex >= topic.exercises.length - 1;

  LessonState copyWith({
    LessonStage? stage,
    int? exerciseIndex,
    Object? currentResponse = _sentinel,
    ExerciseFeedback? feedback = _sentinelFeedback,
    int? correct,
    List<ExerciseAttempt>? attempts,
  }) {
    return LessonState(
      topic: topic,
      stage: stage ?? this.stage,
      exerciseIndex: exerciseIndex ?? this.exerciseIndex,
      currentResponse: identical(currentResponse, _sentinel)
          ? this.currentResponse
          : currentResponse,
      feedback: identical(feedback, _sentinelFeedback) ? this.feedback : feedback,
      correct: correct ?? this.correct,
      attempts: attempts ?? this.attempts,
    );
  }
}

const Object _sentinel = Object();
const ExerciseFeedback _sentinelFeedback = ExerciseFeedback(
  correct: false,
  explanationMd: '__sentinel__',
  responseString: '',
);
