import 'package:freezed_annotation/freezed_annotation.dart';

import 'topic.dart';

part 'module.freezed.dart';
part 'module.g.dart';

/// A coherent unit within a domain (e.g. "Pandas: Series & DataFrames").
/// Topics are ordered children; [prerequisiteIds] are sibling module ids that
/// must be completed before this one unlocks.
@freezed
abstract class Module with _$Module {
  const factory Module({
    required String id,
    required String domainId,
    required int sortOrder,
    required String title,
    required String blurb,
    @Default(<String>[]) List<String> prerequisiteIds,
    required List<Topic> topics,
  }) = _Module;

  factory Module.fromJson(Map<String, dynamic> json) => _$ModuleFromJson(json);
}
