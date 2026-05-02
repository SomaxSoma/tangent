// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attempt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExerciseAttempt {

 String get id; String get exerciseId; String get topicId; bool get isCorrect; int get timeMs; DateTime get attemptedAt; String? get response;
/// Create a copy of ExerciseAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseAttemptCopyWith<ExerciseAttempt> get copyWith => _$ExerciseAttemptCopyWithImpl<ExerciseAttempt>(this as ExerciseAttempt, _$identity);

  /// Serializes this ExerciseAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseAttempt&&(identical(other.id, id) || other.id == id)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.timeMs, timeMs) || other.timeMs == timeMs)&&(identical(other.attemptedAt, attemptedAt) || other.attemptedAt == attemptedAt)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,exerciseId,topicId,isCorrect,timeMs,attemptedAt,response);

@override
String toString() {
  return 'ExerciseAttempt(id: $id, exerciseId: $exerciseId, topicId: $topicId, isCorrect: $isCorrect, timeMs: $timeMs, attemptedAt: $attemptedAt, response: $response)';
}


}

/// @nodoc
abstract mixin class $ExerciseAttemptCopyWith<$Res>  {
  factory $ExerciseAttemptCopyWith(ExerciseAttempt value, $Res Function(ExerciseAttempt) _then) = _$ExerciseAttemptCopyWithImpl;
@useResult
$Res call({
 String id, String exerciseId, String topicId, bool isCorrect, int timeMs, DateTime attemptedAt, String? response
});




}
/// @nodoc
class _$ExerciseAttemptCopyWithImpl<$Res>
    implements $ExerciseAttemptCopyWith<$Res> {
  _$ExerciseAttemptCopyWithImpl(this._self, this._then);

  final ExerciseAttempt _self;
  final $Res Function(ExerciseAttempt) _then;

/// Create a copy of ExerciseAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? exerciseId = null,Object? topicId = null,Object? isCorrect = null,Object? timeMs = null,Object? attemptedAt = null,Object? response = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,timeMs: null == timeMs ? _self.timeMs : timeMs // ignore: cast_nullable_to_non_nullable
as int,attemptedAt: null == attemptedAt ? _self.attemptedAt : attemptedAt // ignore: cast_nullable_to_non_nullable
as DateTime,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExerciseAttempt].
extension ExerciseAttemptPatterns on ExerciseAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExerciseAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExerciseAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExerciseAttempt value)  $default,){
final _that = this;
switch (_that) {
case _ExerciseAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExerciseAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _ExerciseAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String exerciseId,  String topicId,  bool isCorrect,  int timeMs,  DateTime attemptedAt,  String? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExerciseAttempt() when $default != null:
return $default(_that.id,_that.exerciseId,_that.topicId,_that.isCorrect,_that.timeMs,_that.attemptedAt,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String exerciseId,  String topicId,  bool isCorrect,  int timeMs,  DateTime attemptedAt,  String? response)  $default,) {final _that = this;
switch (_that) {
case _ExerciseAttempt():
return $default(_that.id,_that.exerciseId,_that.topicId,_that.isCorrect,_that.timeMs,_that.attemptedAt,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String exerciseId,  String topicId,  bool isCorrect,  int timeMs,  DateTime attemptedAt,  String? response)?  $default,) {final _that = this;
switch (_that) {
case _ExerciseAttempt() when $default != null:
return $default(_that.id,_that.exerciseId,_that.topicId,_that.isCorrect,_that.timeMs,_that.attemptedAt,_that.response);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExerciseAttempt implements ExerciseAttempt {
  const _ExerciseAttempt({required this.id, required this.exerciseId, required this.topicId, required this.isCorrect, required this.timeMs, required this.attemptedAt, this.response});
  factory _ExerciseAttempt.fromJson(Map<String, dynamic> json) => _$ExerciseAttemptFromJson(json);

@override final  String id;
@override final  String exerciseId;
@override final  String topicId;
@override final  bool isCorrect;
@override final  int timeMs;
@override final  DateTime attemptedAt;
@override final  String? response;

/// Create a copy of ExerciseAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseAttemptCopyWith<_ExerciseAttempt> get copyWith => __$ExerciseAttemptCopyWithImpl<_ExerciseAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExerciseAttempt&&(identical(other.id, id) || other.id == id)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.timeMs, timeMs) || other.timeMs == timeMs)&&(identical(other.attemptedAt, attemptedAt) || other.attemptedAt == attemptedAt)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,exerciseId,topicId,isCorrect,timeMs,attemptedAt,response);

@override
String toString() {
  return 'ExerciseAttempt(id: $id, exerciseId: $exerciseId, topicId: $topicId, isCorrect: $isCorrect, timeMs: $timeMs, attemptedAt: $attemptedAt, response: $response)';
}


}

/// @nodoc
abstract mixin class _$ExerciseAttemptCopyWith<$Res> implements $ExerciseAttemptCopyWith<$Res> {
  factory _$ExerciseAttemptCopyWith(_ExerciseAttempt value, $Res Function(_ExerciseAttempt) _then) = __$ExerciseAttemptCopyWithImpl;
@override @useResult
$Res call({
 String id, String exerciseId, String topicId, bool isCorrect, int timeMs, DateTime attemptedAt, String? response
});




}
/// @nodoc
class __$ExerciseAttemptCopyWithImpl<$Res>
    implements _$ExerciseAttemptCopyWith<$Res> {
  __$ExerciseAttemptCopyWithImpl(this._self, this._then);

  final _ExerciseAttempt _self;
  final $Res Function(_ExerciseAttempt) _then;

/// Create a copy of ExerciseAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? exerciseId = null,Object? topicId = null,Object? isCorrect = null,Object? timeMs = null,Object? attemptedAt = null,Object? response = freezed,}) {
  return _then(_ExerciseAttempt(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,timeMs: null == timeMs ? _self.timeMs : timeMs // ignore: cast_nullable_to_non_nullable
as int,attemptedAt: null == attemptedAt ? _self.attemptedAt : attemptedAt // ignore: cast_nullable_to_non_nullable
as DateTime,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
