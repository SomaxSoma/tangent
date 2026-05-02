// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgress _$UserProgressFromJson(Map<String, dynamic> json) =>
    _UserProgress(
      topicId: json['topicId'] as String,
      masteryLevel: (json['masteryLevel'] as num?)?.toInt() ?? 0,
      totalAttempts: (json['totalAttempts'] as num?)?.toInt() ?? 0,
      correctAttempts: (json['correctAttempts'] as num?)?.toInt() ?? 0,
      lastAttemptAt: json['lastAttemptAt'] == null
          ? null
          : DateTime.parse(json['lastAttemptAt'] as String),
    );

Map<String, dynamic> _$UserProgressToJson(_UserProgress instance) =>
    <String, dynamic>{
      'topicId': instance.topicId,
      'masteryLevel': instance.masteryLevel,
      'totalAttempts': instance.totalAttempts,
      'correctAttempts': instance.correctAttempts,
      'lastAttemptAt': instance.lastAttemptAt?.toIso8601String(),
    };
