// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProfile {

 String get id; String? get displayName; String get themePref; int get dailyGoalLessons; bool get sound; bool get haptics; DateTime? get createdAt; DateTime? get seededAt; List<String> get selectedDomainSlugs; Map<String, String> get skillLevels; int get totalXp; int get currentStreak; int get longestStreak; DateTime? get lastActiveDate;
/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileCopyWith<UserProfile> get copyWith => _$UserProfileCopyWithImpl<UserProfile>(this as UserProfile, _$identity);

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.themePref, themePref) || other.themePref == themePref)&&(identical(other.dailyGoalLessons, dailyGoalLessons) || other.dailyGoalLessons == dailyGoalLessons)&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.haptics, haptics) || other.haptics == haptics)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.seededAt, seededAt) || other.seededAt == seededAt)&&const DeepCollectionEquality().equals(other.selectedDomainSlugs, selectedDomainSlugs)&&const DeepCollectionEquality().equals(other.skillLevels, skillLevels)&&(identical(other.totalXp, totalXp) || other.totalXp == totalXp)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&(identical(other.lastActiveDate, lastActiveDate) || other.lastActiveDate == lastActiveDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,themePref,dailyGoalLessons,sound,haptics,createdAt,seededAt,const DeepCollectionEquality().hash(selectedDomainSlugs),const DeepCollectionEquality().hash(skillLevels),totalXp,currentStreak,longestStreak,lastActiveDate);

@override
String toString() {
  return 'UserProfile(id: $id, displayName: $displayName, themePref: $themePref, dailyGoalLessons: $dailyGoalLessons, sound: $sound, haptics: $haptics, createdAt: $createdAt, seededAt: $seededAt, selectedDomainSlugs: $selectedDomainSlugs, skillLevels: $skillLevels, totalXp: $totalXp, currentStreak: $currentStreak, longestStreak: $longestStreak, lastActiveDate: $lastActiveDate)';
}


}

/// @nodoc
abstract mixin class $UserProfileCopyWith<$Res>  {
  factory $UserProfileCopyWith(UserProfile value, $Res Function(UserProfile) _then) = _$UserProfileCopyWithImpl;
@useResult
$Res call({
 String id, String? displayName, String themePref, int dailyGoalLessons, bool sound, bool haptics, DateTime? createdAt, DateTime? seededAt, List<String> selectedDomainSlugs, Map<String, String> skillLevels, int totalXp, int currentStreak, int longestStreak, DateTime? lastActiveDate
});




}
/// @nodoc
class _$UserProfileCopyWithImpl<$Res>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._self, this._then);

  final UserProfile _self;
  final $Res Function(UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = freezed,Object? themePref = null,Object? dailyGoalLessons = null,Object? sound = null,Object? haptics = null,Object? createdAt = freezed,Object? seededAt = freezed,Object? selectedDomainSlugs = null,Object? skillLevels = null,Object? totalXp = null,Object? currentStreak = null,Object? longestStreak = null,Object? lastActiveDate = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,themePref: null == themePref ? _self.themePref : themePref // ignore: cast_nullable_to_non_nullable
as String,dailyGoalLessons: null == dailyGoalLessons ? _self.dailyGoalLessons : dailyGoalLessons // ignore: cast_nullable_to_non_nullable
as int,sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,seededAt: freezed == seededAt ? _self.seededAt : seededAt // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedDomainSlugs: null == selectedDomainSlugs ? _self.selectedDomainSlugs : selectedDomainSlugs // ignore: cast_nullable_to_non_nullable
as List<String>,skillLevels: null == skillLevels ? _self.skillLevels : skillLevels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,totalXp: null == totalXp ? _self.totalXp : totalXp // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,lastActiveDate: freezed == lastActiveDate ? _self.lastActiveDate : lastActiveDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProfile].
extension UserProfilePatterns on UserProfile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfile value)  $default,){
final _that = this;
switch (_that) {
case _UserProfile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfile value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? displayName,  String themePref,  int dailyGoalLessons,  bool sound,  bool haptics,  DateTime? createdAt,  DateTime? seededAt,  List<String> selectedDomainSlugs,  Map<String, String> skillLevels,  int totalXp,  int currentStreak,  int longestStreak,  DateTime? lastActiveDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.id,_that.displayName,_that.themePref,_that.dailyGoalLessons,_that.sound,_that.haptics,_that.createdAt,_that.seededAt,_that.selectedDomainSlugs,_that.skillLevels,_that.totalXp,_that.currentStreak,_that.longestStreak,_that.lastActiveDate);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? displayName,  String themePref,  int dailyGoalLessons,  bool sound,  bool haptics,  DateTime? createdAt,  DateTime? seededAt,  List<String> selectedDomainSlugs,  Map<String, String> skillLevels,  int totalXp,  int currentStreak,  int longestStreak,  DateTime? lastActiveDate)  $default,) {final _that = this;
switch (_that) {
case _UserProfile():
return $default(_that.id,_that.displayName,_that.themePref,_that.dailyGoalLessons,_that.sound,_that.haptics,_that.createdAt,_that.seededAt,_that.selectedDomainSlugs,_that.skillLevels,_that.totalXp,_that.currentStreak,_that.longestStreak,_that.lastActiveDate);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? displayName,  String themePref,  int dailyGoalLessons,  bool sound,  bool haptics,  DateTime? createdAt,  DateTime? seededAt,  List<String> selectedDomainSlugs,  Map<String, String> skillLevels,  int totalXp,  int currentStreak,  int longestStreak,  DateTime? lastActiveDate)?  $default,) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.id,_that.displayName,_that.themePref,_that.dailyGoalLessons,_that.sound,_that.haptics,_that.createdAt,_that.seededAt,_that.selectedDomainSlugs,_that.skillLevels,_that.totalXp,_that.currentStreak,_that.longestStreak,_that.lastActiveDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfile implements UserProfile {
  const _UserProfile({this.id = 'user', this.displayName, this.themePref = 'system', this.dailyGoalLessons = 2, this.sound = true, this.haptics = true, this.createdAt, this.seededAt, final  List<String> selectedDomainSlugs = const <String>[], final  Map<String, String> skillLevels = const <String, String>{}, this.totalXp = 0, this.currentStreak = 0, this.longestStreak = 0, this.lastActiveDate}): _selectedDomainSlugs = selectedDomainSlugs,_skillLevels = skillLevels;
  factory _UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);

@override@JsonKey() final  String id;
@override final  String? displayName;
@override@JsonKey() final  String themePref;
@override@JsonKey() final  int dailyGoalLessons;
@override@JsonKey() final  bool sound;
@override@JsonKey() final  bool haptics;
@override final  DateTime? createdAt;
@override final  DateTime? seededAt;
 final  List<String> _selectedDomainSlugs;
@override@JsonKey() List<String> get selectedDomainSlugs {
  if (_selectedDomainSlugs is EqualUnmodifiableListView) return _selectedDomainSlugs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedDomainSlugs);
}

 final  Map<String, String> _skillLevels;
@override@JsonKey() Map<String, String> get skillLevels {
  if (_skillLevels is EqualUnmodifiableMapView) return _skillLevels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skillLevels);
}

@override@JsonKey() final  int totalXp;
@override@JsonKey() final  int currentStreak;
@override@JsonKey() final  int longestStreak;
@override final  DateTime? lastActiveDate;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileCopyWith<_UserProfile> get copyWith => __$UserProfileCopyWithImpl<_UserProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.themePref, themePref) || other.themePref == themePref)&&(identical(other.dailyGoalLessons, dailyGoalLessons) || other.dailyGoalLessons == dailyGoalLessons)&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.haptics, haptics) || other.haptics == haptics)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.seededAt, seededAt) || other.seededAt == seededAt)&&const DeepCollectionEquality().equals(other._selectedDomainSlugs, _selectedDomainSlugs)&&const DeepCollectionEquality().equals(other._skillLevels, _skillLevels)&&(identical(other.totalXp, totalXp) || other.totalXp == totalXp)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&(identical(other.lastActiveDate, lastActiveDate) || other.lastActiveDate == lastActiveDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,themePref,dailyGoalLessons,sound,haptics,createdAt,seededAt,const DeepCollectionEquality().hash(_selectedDomainSlugs),const DeepCollectionEquality().hash(_skillLevels),totalXp,currentStreak,longestStreak,lastActiveDate);

@override
String toString() {
  return 'UserProfile(id: $id, displayName: $displayName, themePref: $themePref, dailyGoalLessons: $dailyGoalLessons, sound: $sound, haptics: $haptics, createdAt: $createdAt, seededAt: $seededAt, selectedDomainSlugs: $selectedDomainSlugs, skillLevels: $skillLevels, totalXp: $totalXp, currentStreak: $currentStreak, longestStreak: $longestStreak, lastActiveDate: $lastActiveDate)';
}


}

/// @nodoc
abstract mixin class _$UserProfileCopyWith<$Res> implements $UserProfileCopyWith<$Res> {
  factory _$UserProfileCopyWith(_UserProfile value, $Res Function(_UserProfile) _then) = __$UserProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String? displayName, String themePref, int dailyGoalLessons, bool sound, bool haptics, DateTime? createdAt, DateTime? seededAt, List<String> selectedDomainSlugs, Map<String, String> skillLevels, int totalXp, int currentStreak, int longestStreak, DateTime? lastActiveDate
});




}
/// @nodoc
class __$UserProfileCopyWithImpl<$Res>
    implements _$UserProfileCopyWith<$Res> {
  __$UserProfileCopyWithImpl(this._self, this._then);

  final _UserProfile _self;
  final $Res Function(_UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = freezed,Object? themePref = null,Object? dailyGoalLessons = null,Object? sound = null,Object? haptics = null,Object? createdAt = freezed,Object? seededAt = freezed,Object? selectedDomainSlugs = null,Object? skillLevels = null,Object? totalXp = null,Object? currentStreak = null,Object? longestStreak = null,Object? lastActiveDate = freezed,}) {
  return _then(_UserProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,themePref: null == themePref ? _self.themePref : themePref // ignore: cast_nullable_to_non_nullable
as String,dailyGoalLessons: null == dailyGoalLessons ? _self.dailyGoalLessons : dailyGoalLessons // ignore: cast_nullable_to_non_nullable
as int,sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,seededAt: freezed == seededAt ? _self.seededAt : seededAt // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedDomainSlugs: null == selectedDomainSlugs ? _self._selectedDomainSlugs : selectedDomainSlugs // ignore: cast_nullable_to_non_nullable
as List<String>,skillLevels: null == skillLevels ? _self._skillLevels : skillLevels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,totalXp: null == totalXp ? _self.totalXp : totalXp // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,lastActiveDate: freezed == lastActiveDate ? _self.lastActiveDate : lastActiveDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
