// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExerciseMcq _$ExerciseMcqFromJson(Map<String, dynamic> json) => ExerciseMcq(
  id: json['id'] as String,
  topicId: json['topicId'] as String,
  promptMd: json['promptMd'] as String,
  supportingCode: json['supportingCode'] as String?,
  supportingLatex: json['supportingLatex'] as String?,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  correctIndices: (json['correctIndices'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  explanationMd: json['explanationMd'] as String,
  difficulty: (json['difficulty'] as num?)?.toInt() ?? 2,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  $type: json['type'] as String?,
);

Map<String, dynamic> _$ExerciseMcqToJson(ExerciseMcq instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'promptMd': instance.promptMd,
      'supportingCode': instance.supportingCode,
      'supportingLatex': instance.supportingLatex,
      'options': instance.options,
      'correctIndices': instance.correctIndices,
      'explanationMd': instance.explanationMd,
      'difficulty': instance.difficulty,
      'tags': instance.tags,
      'type': instance.$type,
    };

ExerciseFillBlank _$ExerciseFillBlankFromJson(Map<String, dynamic> json) =>
    ExerciseFillBlank(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      templateMd: json['templateMd'] as String,
      blanks: (json['blanks'] as List<dynamic>)
          .map((e) => FillBlank.fromJson(e as Map<String, dynamic>))
          .toList(),
      explanationMd: json['explanationMd'] as String,
      difficulty: (json['difficulty'] as num?)?.toInt() ?? 2,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$ExerciseFillBlankToJson(ExerciseFillBlank instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'templateMd': instance.templateMd,
      'blanks': instance.blanks.map((e) => e.toJson()).toList(),
      'explanationMd': instance.explanationMd,
      'difficulty': instance.difficulty,
      'tags': instance.tags,
      'type': instance.$type,
    };

ExerciseTypeLine _$ExerciseTypeLineFromJson(Map<String, dynamic> json) =>
    ExerciseTypeLine(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      promptMd: json['promptMd'] as String,
      supportingMd: json['supportingMd'] as String?,
      expected: json['expected'] as String,
      normalizers:
          (json['normalizers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>['whitespace', 'quote_style'],
      explanationMd: json['explanationMd'] as String,
      difficulty: (json['difficulty'] as num?)?.toInt() ?? 2,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$ExerciseTypeLineToJson(ExerciseTypeLine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'promptMd': instance.promptMd,
      'supportingMd': instance.supportingMd,
      'expected': instance.expected,
      'normalizers': instance.normalizers,
      'explanationMd': instance.explanationMd,
      'difficulty': instance.difficulty,
      'tags': instance.tags,
      'type': instance.$type,
    };

ExerciseNumeric _$ExerciseNumericFromJson(Map<String, dynamic> json) =>
    ExerciseNumeric(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      promptMd: json['promptMd'] as String,
      supportingMd: json['supportingMd'] as String?,
      expected: (json['expected'] as num).toDouble(),
      tolerance: (json['tolerance'] as num?)?.toDouble() ?? 0.0,
      unit: json['unit'] as String?,
      explanationMd: json['explanationMd'] as String,
      difficulty: (json['difficulty'] as num?)?.toInt() ?? 2,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$ExerciseNumericToJson(ExerciseNumeric instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'promptMd': instance.promptMd,
      'supportingMd': instance.supportingMd,
      'expected': instance.expected,
      'tolerance': instance.tolerance,
      'unit': instance.unit,
      'explanationMd': instance.explanationMd,
      'difficulty': instance.difficulty,
      'tags': instance.tags,
      'type': instance.$type,
    };

_FillBlank _$FillBlankFromJson(Map<String, dynamic> json) => _FillBlank(
  index: (json['index'] as num).toInt(),
  accepts: (json['accepts'] as List<dynamic>).map((e) => e as String).toList(),
  caseSensitive: json['caseSensitive'] as bool? ?? false,
);

Map<String, dynamic> _$FillBlankToJson(_FillBlank instance) =>
    <String, dynamic>{
      'index': instance.index,
      'accepts': instance.accepts,
      'caseSensitive': instance.caseSensitive,
    };
