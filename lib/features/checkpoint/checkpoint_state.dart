import '../../data/models/attempt.dart';
import '../../data/models/exercise.dart';
import '../lesson/lesson_state.dart' show ExerciseFeedback;

/// One item inside a checkpoint test: a single exercise plus the topic it
/// came from (so we can group accuracy by topic in the summary).
class CheckpointItem {
  const CheckpointItem({
    required this.topicId,
    required this.topicTitle,
    required this.exercise,
  });
  final String topicId;
  final String topicTitle;
  final Exercise exercise;
}

class CheckpointState {
  const CheckpointState({
    required this.domainSlug,
    required this.domainName,
    required this.items,
    this.index = 0,
    this.currentResponse,
    this.feedback,
    this.correct = 0,
    this.attempts = const <ExerciseAttempt>[],
    this.done = false,
  });

  final String domainSlug;
  final String domainName;
  final List<CheckpointItem> items;
  final int index;
  final Object? currentResponse;
  final ExerciseFeedback? feedback;
  final int correct;
  final List<ExerciseAttempt> attempts;
  final bool done;

  CheckpointItem get current => items[index];
  int get total => items.length;
  bool get isLast => index >= items.length - 1;

  /// Per-topic accuracy snapshot for the summary screen — only topics that
  /// were sampled appear.
  Map<String, ({String title, int correct, int total})> accuracyByTopic() {
    final Map<String, ({String title, int correct, int total})> out =
        <String, ({String title, int correct, int total})>{};
    final Map<String, int> correctByTopic = <String, int>{};
    final Map<String, int> totalByTopic = <String, int>{};
    final Map<String, String> titleByTopic = <String, String>{};

    for (final CheckpointItem item in items) {
      titleByTopic[item.topicId] = item.topicTitle;
      totalByTopic.update(item.topicId, (int v) => v + 1, ifAbsent: () => 1);
    }
    for (final ExerciseAttempt a in attempts) {
      if (a.isCorrect) {
        correctByTopic.update(a.topicId, (int v) => v + 1, ifAbsent: () => 1);
      }
    }
    for (final String tid in titleByTopic.keys) {
      out[tid] = (
        title: titleByTopic[tid]!,
        correct: correctByTopic[tid] ?? 0,
        total: totalByTopic[tid] ?? 0,
      );
    }
    return out;
  }

  CheckpointState copyWith({
    int? index,
    Object? currentResponse = _sentinel,
    ExerciseFeedback? feedback = _sentinelFeedback,
    int? correct,
    List<ExerciseAttempt>? attempts,
    bool? done,
  }) {
    return CheckpointState(
      domainSlug: domainSlug,
      domainName: domainName,
      items: items,
      index: index ?? this.index,
      currentResponse: identical(currentResponse, _sentinel)
          ? this.currentResponse
          : currentResponse,
      feedback:
          identical(feedback, _sentinelFeedback) ? this.feedback : feedback,
      correct: correct ?? this.correct,
      attempts: attempts ?? this.attempts,
      done: done ?? this.done,
    );
  }
}

const Object _sentinel = Object();
const ExerciseFeedback _sentinelFeedback = ExerciseFeedback(
  correct: false,
  explanationMd: '__sentinel__',
  responseString: '',
);
