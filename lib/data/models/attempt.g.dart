// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attempt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExerciseAttempt _$ExerciseAttemptFromJson(Map<String, dynamic> json) =>
    _ExerciseAttempt(
      id: json['id'] as String,
      exerciseId: json['exerciseId'] as String,
      topicId: json['topicId'] as String,
      isCorrect: json['isCorrect'] as bool,
      timeMs: (json['timeMs'] as num).toInt(),
      attemptedAt: DateTime.parse(json['attemptedAt'] as String),
      response: json['response'] as String?,
    );

Map<String, dynamic> _$ExerciseAttemptToJson(_ExerciseAttempt instance) =>
    <String, dynamic>{
      'id': instance.id,
      'exerciseId': instance.exerciseId,
      'topicId': instance.topicId,
      'isCorrect': instance.isCorrect,
      'timeMs': instance.timeMs,
      'attemptedAt': instance.attemptedAt.toIso8601String(),
      'response': instance.response,
    };
