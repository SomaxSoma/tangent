import 'package:freezed_annotation/freezed_annotation.dart';

part 'walkthrough_block.freezed.dart';
part 'walkthrough_block.g.dart';

/// One ordered piece of a topic's walkthrough pane. Sealed union; the
/// renderer switches on the subtype. JSON discriminator key is `type`.
///
/// - text: prose
/// - code: executable-looking snippet, optional per-line annotations (1-based
///   line number -> tip shown in a bottom sheet)
/// - math: a LaTeX expression
/// - table: small "before / after" cell
/// - chart: spec consumed by fl_chart
@Freezed(unionKey: 'type', unionValueCase: FreezedUnionCase.snake)
sealed class WalkthroughBlock with _$WalkthroughBlock {
  const factory WalkthroughBlock.text({
    required String markdown,
  }) = WalkthroughText;

  const factory WalkthroughBlock.code({
    required String code,
    @Default('python') String language,
    @Default(<String, String>{}) Map<String, String> lineAnnotations,
  }) = WalkthroughCode;

  const factory WalkthroughBlock.math({
    required String latex,
    String? caption,
  }) = WalkthroughMath;

  const factory WalkthroughBlock.table({
    required List<String> columns,
    required List<List<String>> rows,
    String? caption,
  }) = WalkthroughTable;

  const factory WalkthroughBlock.chart({
    required ChartSpec spec,
  }) = WalkthroughChart;

  factory WalkthroughBlock.fromJson(Map<String, dynamic> json) =>
      _$WalkthroughBlockFromJson(json);
}

/// Minimal chart spec — consumed by `fl_chart` widgets in Phase 4.
/// Each entry in [series] is a flat list interleaving x and y values.
@freezed
abstract class ChartSpec with _$ChartSpec {
  const factory ChartSpec({
    required String kind, // 'line' | 'scatter' | 'bar'
    required String xLabel,
    required String yLabel,
    required List<List<double>> series,
    @Default(<String>[]) List<String> seriesLabels,
  }) = _ChartSpec;

  factory ChartSpec.fromJson(Map<String, dynamic> json) =>
      _$ChartSpecFromJson(json);
}
