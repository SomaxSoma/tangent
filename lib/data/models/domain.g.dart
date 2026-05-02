// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'domain.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Domain _$DomainFromJson(Map<String, dynamic> json) => _Domain(
  id: json['id'] as String,
  slug: json['slug'] as String,
  name: json['name'] as String,
  blurb: json['blurb'] as String,
  accentColor: json['accentColor'] as String,
  iconKey: json['iconKey'] as String,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$DomainToJson(_Domain instance) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'name': instance.name,
  'blurb': instance.blurb,
  'accentColor': instance.accentColor,
  'iconKey': instance.iconKey,
  'sortOrder': instance.sortOrder,
};
