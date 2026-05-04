import '../../data/models/exercise.dart';
import '../../shared/utils/normalizer.dart';

/// Outcome of grading a single exercise.
class GradingResult {
  const GradingResult({
    required this.correct,
    required this.responseString,
    this.perBlankCorrect = const <bool>[],
  });

  final bool correct;

  /// Stable string rendering of what the user submitted, for storage in
  /// [ExerciseAttempt.response] and the mistakes feed.
  final String responseString;

  /// Per-blank correctness flags (FillBlank only). Empty for other types.
  final List<bool> perBlankCorrect;
}

/// Pure dispatcher. Caller passes the user's typed/selected value boxed in
/// [Object]; each grader knows the expected runtime shape.
GradingResult grade(Exercise exercise, Object? response) => switch (exercise) {
      ExerciseMcq() => _gradeMcq(exercise, response),
      ExerciseFillBlank() => _gradeFillBlank(exercise, response),
      ExerciseTypeLine() => _gradeTypeLine(exercise, response),
      ExerciseNumeric() => _gradeNumeric(exercise, response),
    };

GradingResult _gradeMcq(ExerciseMcq ex, Object? response) {
  final Set<int> picked =
      response is List<int> ? response.toSet() : <int>{};
  final Set<int> correct = ex.correctIndices.toSet();
  final bool ok =
      picked.length == correct.length && picked.containsAll(correct);
  final List<int> sortedPicks = picked.toList()..sort();
  return GradingResult(
    correct: ok,
    responseString:
        sortedPicks.isEmpty ? '<no answer>' : sortedPicks.join(','),
  );
}

GradingResult _gradeFillBlank(ExerciseFillBlank ex, Object? response) {
  final List<String> answers =
      response is List<String> ? List<String>.from(response) : <String>[];
  final List<bool> perBlank = <bool>[];
  for (int i = 0; i < ex.blanks.length; i++) {
    final FillBlank blank = ex.blanks[i];
    final String given = i < answers.length ? answers[i] : '';
    final String normGiven = blank.caseSensitive ? given.trim() : given.trim().toLowerCase();
    final bool ok = blank.accepts.any((String accept) {
      final String normAccept =
          blank.caseSensitive ? accept : accept.toLowerCase();
      return normGiven == normAccept;
    });
    perBlank.add(ok);
  }
  final bool allOk = perBlank.isNotEmpty && perBlank.every((b) => b);
  return GradingResult(
    correct: allOk,
    responseString: answers.join(' | '),
    perBlankCorrect: perBlank,
  );
}

GradingResult _gradeTypeLine(ExerciseTypeLine ex, Object? response) {
  final String input = response is String ? response : '';
  final String normInput = normalize(input, ex.normalizers);
  final String normExpected = normalize(ex.expected, ex.normalizers);
  return GradingResult(
    correct: normInput == normExpected,
    responseString: input,
  );
}

GradingResult _gradeNumeric(ExerciseNumeric ex, Object? response) {
  num? value;
  if (response is num) {
    value = response;
  } else if (response is String) {
    value = num.tryParse(response.trim());
  }
  if (value == null) {
    return GradingResult(correct: false, responseString: '<no answer>');
  }
  final double diff = (value.toDouble() - ex.expected).abs();
  return GradingResult(
    correct: diff <= ex.tolerance + 1e-9,
    responseString: '$value',
  );
}
