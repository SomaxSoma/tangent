// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'srs_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SrsSchedule _$SrsScheduleFromJson(Map<String, dynamic> json) => _SrsSchedule(
  topicId: json['topicId'] as String,
  easiness: (json['easiness'] as num?)?.toDouble() ?? 2.5,
  intervalDays: (json['intervalDays'] as num?)?.toInt() ?? 0,
  repetitions: (json['repetitions'] as num?)?.toInt() ?? 0,
  dueAt: json['dueAt'] == null ? null : DateTime.parse(json['dueAt'] as String),
);

Map<String, dynamic> _$SrsScheduleToJson(_SrsSchedule instance) =>
    <String, dynamic>{
      'topicId': instance.topicId,
      'easiness': instance.easiness,
      'intervalDays': instance.intervalDays,
      'repetitions': instance.repetitions,
      'dueAt': instance.dueAt?.toIso8601String(),
    };
