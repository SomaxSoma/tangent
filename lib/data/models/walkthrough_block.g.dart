// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'walkthrough_block.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalkthroughText _$WalkthroughTextFromJson(Map<String, dynamic> json) =>
    WalkthroughText(
      markdown: json['markdown'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$WalkthroughTextToJson(WalkthroughText instance) =>
    <String, dynamic>{'markdown': instance.markdown, 'type': instance.$type};

WalkthroughCode _$WalkthroughCodeFromJson(Map<String, dynamic> json) =>
    WalkthroughCode(
      code: json['code'] as String,
      language: json['language'] as String? ?? 'python',
      lineAnnotations:
          (json['lineAnnotations'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$WalkthroughCodeToJson(WalkthroughCode instance) =>
    <String, dynamic>{
      'code': instance.code,
      'language': instance.language,
      'lineAnnotations': instance.lineAnnotations,
      'type': instance.$type,
    };

WalkthroughMath _$WalkthroughMathFromJson(Map<String, dynamic> json) =>
    WalkthroughMath(
      latex: json['latex'] as String,
      caption: json['caption'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$WalkthroughMathToJson(WalkthroughMath instance) =>
    <String, dynamic>{
      'latex': instance.latex,
      'caption': instance.caption,
      'type': instance.$type,
    };

WalkthroughTable _$WalkthroughTableFromJson(Map<String, dynamic> json) =>
    WalkthroughTable(
      columns: (json['columns'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      rows: (json['rows'] as List<dynamic>)
          .map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList(),
      caption: json['caption'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$WalkthroughTableToJson(WalkthroughTable instance) =>
    <String, dynamic>{
      'columns': instance.columns,
      'rows': instance.rows,
      'caption': instance.caption,
      'type': instance.$type,
    };

WalkthroughChart _$WalkthroughChartFromJson(Map<String, dynamic> json) =>
    WalkthroughChart(
      spec: ChartSpec.fromJson(json['spec'] as Map<String, dynamic>),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$WalkthroughChartToJson(WalkthroughChart instance) =>
    <String, dynamic>{'spec': instance.spec.toJson(), 'type': instance.$type};

_ChartSpec _$ChartSpecFromJson(Map<String, dynamic> json) => _ChartSpec(
  kind: json['kind'] as String,
  xLabel: json['xLabel'] as String,
  yLabel: json['yLabel'] as String,
  series: (json['series'] as List<dynamic>)
      .map(
        (e) => (e as List<dynamic>).map((e) => (e as num).toDouble()).toList(),
      )
      .toList(),
  seriesLabels:
      (json['seriesLabels'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$ChartSpecToJson(_ChartSpec instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'xLabel': instance.xLabel,
      'yLabel': instance.yLabel,
      'series': instance.series,
      'seriesLabels': instance.seriesLabels,
    };
