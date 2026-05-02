// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_bundle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContentBundle _$ContentBundleFromJson(Map<String, dynamic> json) =>
    _ContentBundle(
      domain: Domain.fromJson(json['domain'] as Map<String, dynamic>),
      modules: (json['modules'] as List<dynamic>)
          .map((e) => Module.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContentBundleToJson(_ContentBundle instance) =>
    <String, dynamic>{
      'domain': instance.domain.toJson(),
      'modules': instance.modules.map((e) => e.toJson()).toList(),
    };
