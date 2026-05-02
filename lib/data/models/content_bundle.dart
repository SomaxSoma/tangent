import 'package:freezed_annotation/freezed_annotation.dart';

import 'domain.dart';
import 'module.dart';

part 'content_bundle.freezed.dart';
part 'content_bundle.g.dart';

/// Shape of a single seed JSON file in `assets/content/<domain>/<file>.json`.
/// One bundle = one domain + its modules (with topics + exercises nested).
/// The ContentLoader unions all bundles into one in-memory tree, then writes
/// the rows into Drift on first run.
@freezed
abstract class ContentBundle with _$ContentBundle {
  const factory ContentBundle({
    required Domain domain,
    required List<Module> modules,
  }) = _ContentBundle;

  factory ContentBundle.fromJson(Map<String, dynamic> json) =>
      _$ContentBundleFromJson(json);
}
