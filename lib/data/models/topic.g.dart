// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Topic _$TopicFromJson(Map<String, dynamic> json) => _Topic(
  id: json['id'] as String,
  moduleId: json['moduleId'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  title: json['title'] as String,
  conceptMarkdown: json['conceptMarkdown'] as String,
  useCaseMarkdown: json['useCaseMarkdown'] as String,
  walkthroughBlocks: (json['walkthroughBlocks'] as List<dynamic>)
      .map((e) => WalkthroughBlock.fromJson(e as Map<String, dynamic>))
      .toList(),
  exercises: (json['exercises'] as List<dynamic>)
      .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
      .toList(),
  estMinutes: (json['estMinutes'] as num?)?.toInt() ?? 3,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$TopicToJson(_Topic instance) => <String, dynamic>{
  'id': instance.id,
  'moduleId': instance.moduleId,
  'sortOrder': instance.sortOrder,
  'title': instance.title,
  'conceptMarkdown': instance.conceptMarkdown,
  'useCaseMarkdown': instance.useCaseMarkdown,
  'walkthroughBlocks': instance.walkthroughBlocks
      .map((e) => e.toJson())
      .toList(),
  'exercises': instance.exercises.map((e) => e.toJson()).toList(),
  'estMinutes': instance.estMinutes,
  'tags': instance.tags,
};
