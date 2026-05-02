import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise.freezed.dart';
part 'exercise.g.dart';

/// A practice item attached to a topic. Sealed union over four subtypes;
/// the lesson player picks a renderer based on the subtype. JSON
/// discriminator key is `type`.
///
/// - mcq: prompt + options + correctIndices (single or multi-select).
/// - fillBlank: template with `{{1}}`, `{{2}}` placeholders, each with an
///   accept-list and case-sensitivity flag.
/// - typeLine: monospaced free-text input; grader normalizes whitespace and
///   quote style by default.
/// - numeric: numeric input with absolute tolerance.
@Freezed(unionKey: 'type', unionValueCase: FreezedUnionCase.snake)
sealed class Exercise with _$Exercise {
  const factory Exercise.mcq({
    required String id,
    required String topicId,
    required String promptMd,
    String? supportingCode,
    String? supportingLatex,
    required List<String> options,
    required List<int> correctIndices,
    required String explanationMd,
    @Default(2) int difficulty,
    @Default(<String>[]) List<String> tags,
  }) = ExerciseMcq;

  const factory Exercise.fillBlank({
    required String id,
    required String topicId,
    required String templateMd,
    required List<FillBlank> blanks,
    required String explanationMd,
    @Default(2) int difficulty,
    @Default(<String>[]) List<String> tags,
  }) = ExerciseFillBlank;

  const factory Exercise.typeLine({
    required String id,
    required String topicId,
    required String promptMd,
    String? supportingMd,
    required String expected,
    @Default(<String>['whitespace', 'quote_style'])
    List<String> normalizers,
    required String explanationMd,
    @Default(2) int difficulty,
    @Default(<String>[]) List<String> tags,
  }) = ExerciseTypeLine;

  const factory Exercise.numeric({
    required String id,
    required String topicId,
    required String promptMd,
    String? supportingMd,
    required double expected,
    @Default(0.0) double tolerance,
    String? unit,
    required String explanationMd,
    @Default(2) int difficulty,
    @Default(<String>[]) List<String> tags,
  }) = ExerciseNumeric;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}

/// One blank in a [ExerciseFillBlank.templateMd]. The blank's `index`
/// matches the `{{N}}` placeholder; `accepts` is the list of canonical
/// strings that count as correct (additional normalizers can be added at
/// grade time).
@freezed
abstract class FillBlank with _$FillBlank {
  const factory FillBlank({
    required int index,
    required List<String> accepts,
    @Default(false) bool caseSensitive,
  }) = _FillBlank;

  factory FillBlank.fromJson(Map<String, dynamic> json) =>
      _$FillBlankFromJson(json);
}
