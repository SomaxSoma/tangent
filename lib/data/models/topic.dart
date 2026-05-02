import 'package:freezed_annotation/freezed_annotation.dart';

import 'exercise.dart';
import 'walkthrough_block.dart';

part 'topic.freezed.dart';
part 'topic.g.dart';

/// One short lesson (~2–8 min). The lesson player walks Concept ->
/// Walkthrough (the [walkthroughBlocks]) -> Practice (the [exercises]).
///
/// [conceptMarkdown] is plain-language explanation; [useCaseMarkdown] is
/// always framed as an AI safety scenario, never generic ML.
@freezed
abstract class Topic with _$Topic {
  const factory Topic({
    required String id,
    required String moduleId,
    required int sortOrder,
    required String title,
    required String conceptMarkdown,
    required String useCaseMarkdown,
    required List<WalkthroughBlock> walkthroughBlocks,
    required List<Exercise> exercises,
    @Default(3) int estMinutes,
    @Default(<String>[]) List<String> tags,
  }) = _Topic;

  factory Topic.fromJson(Map<String, dynamic> json) => _$TopicFromJson(json);
}
