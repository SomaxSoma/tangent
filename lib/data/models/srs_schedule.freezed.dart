// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'srs_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SrsSchedule {

 String get topicId; double get easiness; int get intervalDays; int get repetitions; DateTime? get dueAt;
/// Create a copy of SrsSchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SrsScheduleCopyWith<SrsSchedule> get copyWith => _$SrsScheduleCopyWithImpl<SrsSchedule>(this as SrsSchedule, _$identity);

  /// Serializes this SrsSchedule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SrsSchedule&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.easiness, easiness) || other.easiness == easiness)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicId,easiness,intervalDays,repetitions,dueAt);

@override
String toString() {
  return 'SrsSchedule(topicId: $topicId, easiness: $easiness, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt)';
}


}

/// @nodoc
abstract mixin class $SrsScheduleCopyWith<$Res>  {
  factory $SrsScheduleCopyWith(SrsSchedule value, $Res Function(SrsSchedule) _then) = _$SrsScheduleCopyWithImpl;
@useResult
$Res call({
 String topicId, double easiness, int intervalDays, int repetitions, DateTime? dueAt
});




}
/// @nodoc
class _$SrsScheduleCopyWithImpl<$Res>
    implements $SrsScheduleCopyWith<$Res> {
  _$SrsScheduleCopyWithImpl(this._self, this._then);

  final SrsSchedule _self;
  final $Res Function(SrsSchedule) _then;

/// Create a copy of SrsSchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicId = null,Object? easiness = null,Object? intervalDays = null,Object? repetitions = null,Object? dueAt = freezed,}) {
  return _then(_self.copyWith(
topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,easiness: null == easiness ? _self.easiness : easiness // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SrsSchedule].
extension SrsSchedulePatterns on SrsSchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SrsSchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SrsSchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SrsSchedule value)  $default,){
final _that = this;
switch (_that) {
case _SrsSchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SrsSchedule value)?  $default,){
final _that = this;
switch (_that) {
case _SrsSchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicId,  double easiness,  int intervalDays,  int repetitions,  DateTime? dueAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SrsSchedule() when $default != null:
return $default(_that.topicId,_that.easiness,_that.intervalDays,_that.repetitions,_that.dueAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicId,  double easiness,  int intervalDays,  int repetitions,  DateTime? dueAt)  $default,) {final _that = this;
switch (_that) {
case _SrsSchedule():
return $default(_that.topicId,_that.easiness,_that.intervalDays,_that.repetitions,_that.dueAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicId,  double easiness,  int intervalDays,  int repetitions,  DateTime? dueAt)?  $default,) {final _that = this;
switch (_that) {
case _SrsSchedule() when $default != null:
return $default(_that.topicId,_that.easiness,_that.intervalDays,_that.repetitions,_that.dueAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SrsSchedule implements SrsSchedule {
  const _SrsSchedule({required this.topicId, this.easiness = 2.5, this.intervalDays = 0, this.repetitions = 0, this.dueAt});
  factory _SrsSchedule.fromJson(Map<String, dynamic> json) => _$SrsScheduleFromJson(json);

@override final  String topicId;
@override@JsonKey() final  double easiness;
@override@JsonKey() final  int intervalDays;
@override@JsonKey() final  int repetitions;
@override final  DateTime? dueAt;

/// Create a copy of SrsSchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SrsScheduleCopyWith<_SrsSchedule> get copyWith => __$SrsScheduleCopyWithImpl<_SrsSchedule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SrsScheduleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SrsSchedule&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.easiness, easiness) || other.easiness == easiness)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicId,easiness,intervalDays,repetitions,dueAt);

@override
String toString() {
  return 'SrsSchedule(topicId: $topicId, easiness: $easiness, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt)';
}


}

/// @nodoc
abstract mixin class _$SrsScheduleCopyWith<$Res> implements $SrsScheduleCopyWith<$Res> {
  factory _$SrsScheduleCopyWith(_SrsSchedule value, $Res Function(_SrsSchedule) _then) = __$SrsScheduleCopyWithImpl;
@override @useResult
$Res call({
 String topicId, double easiness, int intervalDays, int repetitions, DateTime? dueAt
});




}
/// @nodoc
class __$SrsScheduleCopyWithImpl<$Res>
    implements _$SrsScheduleCopyWith<$Res> {
  __$SrsScheduleCopyWithImpl(this._self, this._then);

  final _SrsSchedule _self;
  final $Res Function(_SrsSchedule) _then;

/// Create a copy of SrsSchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicId = null,Object? easiness = null,Object? intervalDays = null,Object? repetitions = null,Object? dueAt = freezed,}) {
  return _then(_SrsSchedule(
topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,easiness: null == easiness ? _self.easiness : easiness // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,dueAt: freezed == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
