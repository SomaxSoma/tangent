// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  id: json['id'] as String? ?? 'user',
  displayName: json['displayName'] as String?,
  themePref: json['themePref'] as String? ?? 'system',
  dailyGoalLessons: (json['dailyGoalLessons'] as num?)?.toInt() ?? 2,
  sound: json['sound'] as bool? ?? true,
  haptics: json['haptics'] as bool? ?? true,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  seededAt: json['seededAt'] == null
      ? null
      : DateTime.parse(json['seededAt'] as String),
  selectedDomainSlugs:
      (json['selectedDomainSlugs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  skillLevels:
      (json['skillLevels'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  totalXp: (json['totalXp'] as num?)?.toInt() ?? 0,
  currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
  longestStreak: (json['longestStreak'] as num?)?.toInt() ?? 0,
  lastActiveDate: json['lastActiveDate'] == null
      ? null
      : DateTime.parse(json['lastActiveDate'] as String),
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'themePref': instance.themePref,
      'dailyGoalLessons': instance.dailyGoalLessons,
      'sound': instance.sound,
      'haptics': instance.haptics,
      'createdAt': instance.createdAt?.toIso8601String(),
      'seededAt': instance.seededAt?.toIso8601String(),
      'selectedDomainSlugs': instance.selectedDomainSlugs,
      'skillLevels': instance.skillLevels,
      'totalXp': instance.totalXp,
      'currentStreak': instance.currentStreak,
      'longestStreak': instance.longestStreak,
      'lastActiveDate': instance.lastActiveDate?.toIso8601String(),
    };
