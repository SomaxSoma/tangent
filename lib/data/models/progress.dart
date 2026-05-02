import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress.freezed.dart';
part 'progress.g.dart';

/// Per-topic progress. [masteryLevel] is on a 0..3 scale and feeds the
/// Path's lock/current/done node states and the Checkpoint's unlock rule
/// (all topics in a domain at >=2 unlocks the domain checkpoint).
@freezed
abstract class UserProgress with _$UserProgress {
  const factory UserProgress({
    required String topicId,
    @Default(0) int masteryLevel,
    @Default(0) int totalAttempts,
    @Default(0) int correctAttempts,
    DateTime? lastAttemptAt,
  }) = _UserProgress;

  factory UserProgress.fromJson(Map<String, dynamic> json) =>
      _$UserProgressFromJson(json);
}
