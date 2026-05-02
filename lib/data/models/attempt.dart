import 'package:freezed_annotation/freezed_annotation.dart';

part 'attempt.freezed.dart';
part 'attempt.g.dart';

/// A user's single attempt at one exercise. Stored history feeds mistake
/// review and SRS quality scoring. [response] is a stringified rendering of
/// whatever the user typed/selected (kept generic across exercise types).
@freezed
abstract class ExerciseAttempt with _$ExerciseAttempt {
  const factory ExerciseAttempt({
    required String id,
    required String exerciseId,
    required String topicId,
    required bool isCorrect,
    required int timeMs,
    required DateTime attemptedAt,
    String? response,
  }) = _ExerciseAttempt;

  factory ExerciseAttempt.fromJson(Map<String, dynamic> json) =>
      _$ExerciseAttemptFromJson(json);
}
