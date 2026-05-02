import 'package:freezed_annotation/freezed_annotation.dart';

part 'domain.freezed.dart';
part 'domain.g.dart';

/// One of the four learning domains. Identified by `slug` (pandas, matplotlib,
/// linear_algebra, differential_calculus). [accentColor] is a 6-digit hex
/// (e.g. "#D2542A"); [iconKey] maps to a known icon in the UI.
@freezed
abstract class Domain with _$Domain {
  const factory Domain({
    required String id,
    required String slug,
    required String name,
    required String blurb,
    required String accentColor,
    required String iconKey,
    @Default(0) int sortOrder,
  }) = _Domain;

  factory Domain.fromJson(Map<String, dynamic> json) => _$DomainFromJson(json);
}
