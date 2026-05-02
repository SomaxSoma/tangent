// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'module.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Module _$ModuleFromJson(Map<String, dynamic> json) => _Module(
  id: json['id'] as String,
  domainId: json['domainId'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  title: json['title'] as String,
  blurb: json['blurb'] as String,
  prerequisiteIds:
      (json['prerequisiteIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  topics: (json['topics'] as List<dynamic>)
      .map((e) => Topic.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ModuleToJson(_Module instance) => <String, dynamic>{
  'id': instance.id,
  'domainId': instance.domainId,
  'sortOrder': instance.sortOrder,
  'title': instance.title,
  'blurb': instance.blurb,
  'prerequisiteIds': instance.prerequisiteIds,
  'topics': instance.topics.map((e) => e.toJson()).toList(),
};
