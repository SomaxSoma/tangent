// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Topic {

 String get id; String get moduleId; int get sortOrder; String get title; String get conceptMarkdown; String get useCaseMarkdown; List<WalkthroughBlock> get walkthroughBlocks; List<Exercise> get exercises; int get estMinutes; List<String> get tags;
/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicCopyWith<Topic> get copyWith => _$TopicCopyWithImpl<Topic>(this as Topic, _$identity);

  /// Serializes this Topic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Topic&&(identical(other.id, id) || other.id == id)&&(identical(other.moduleId, moduleId) || other.moduleId == moduleId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.title, title) || other.title == title)&&(identical(other.conceptMarkdown, conceptMarkdown) || other.conceptMarkdown == conceptMarkdown)&&(identical(other.useCaseMarkdown, useCaseMarkdown) || other.useCaseMarkdown == useCaseMarkdown)&&const DeepCollectionEquality().equals(other.walkthroughBlocks, walkthroughBlocks)&&const DeepCollectionEquality().equals(other.exercises, exercises)&&(identical(other.estMinutes, estMinutes) || other.estMinutes == estMinutes)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,moduleId,sortOrder,title,conceptMarkdown,useCaseMarkdown,const DeepCollectionEquality().hash(walkthroughBlocks),const DeepCollectionEquality().hash(exercises),estMinutes,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'Topic(id: $id, moduleId: $moduleId, sortOrder: $sortOrder, title: $title, conceptMarkdown: $conceptMarkdown, useCaseMarkdown: $useCaseMarkdown, walkthroughBlocks: $walkthroughBlocks, exercises: $exercises, estMinutes: $estMinutes, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $TopicCopyWith<$Res>  {
  factory $TopicCopyWith(Topic value, $Res Function(Topic) _then) = _$TopicCopyWithImpl;
@useResult
$Res call({
 String id, String moduleId, int sortOrder, String title, String conceptMarkdown, String useCaseMarkdown, List<WalkthroughBlock> walkthroughBlocks, List<Exercise> exercises, int estMinutes, List<String> tags
});




}
/// @nodoc
class _$TopicCopyWithImpl<$Res>
    implements $TopicCopyWith<$Res> {
  _$TopicCopyWithImpl(this._self, this._then);

  final Topic _self;
  final $Res Function(Topic) _then;

/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? moduleId = null,Object? sortOrder = null,Object? title = null,Object? conceptMarkdown = null,Object? useCaseMarkdown = null,Object? walkthroughBlocks = null,Object? exercises = null,Object? estMinutes = null,Object? tags = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,moduleId: null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,conceptMarkdown: null == conceptMarkdown ? _self.conceptMarkdown : conceptMarkdown // ignore: cast_nullable_to_non_nullable
as String,useCaseMarkdown: null == useCaseMarkdown ? _self.useCaseMarkdown : useCaseMarkdown // ignore: cast_nullable_to_non_nullable
as String,walkthroughBlocks: null == walkthroughBlocks ? _self.walkthroughBlocks : walkthroughBlocks // ignore: cast_nullable_to_non_nullable
as List<WalkthroughBlock>,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<Exercise>,estMinutes: null == estMinutes ? _self.estMinutes : estMinutes // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Topic].
extension TopicPatterns on Topic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Topic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Topic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Topic value)  $default,){
final _that = this;
switch (_that) {
case _Topic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Topic value)?  $default,){
final _that = this;
switch (_that) {
case _Topic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String moduleId,  int sortOrder,  String title,  String conceptMarkdown,  String useCaseMarkdown,  List<WalkthroughBlock> walkthroughBlocks,  List<Exercise> exercises,  int estMinutes,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Topic() when $default != null:
return $default(_that.id,_that.moduleId,_that.sortOrder,_that.title,_that.conceptMarkdown,_that.useCaseMarkdown,_that.walkthroughBlocks,_that.exercises,_that.estMinutes,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String moduleId,  int sortOrder,  String title,  String conceptMarkdown,  String useCaseMarkdown,  List<WalkthroughBlock> walkthroughBlocks,  List<Exercise> exercises,  int estMinutes,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _Topic():
return $default(_that.id,_that.moduleId,_that.sortOrder,_that.title,_that.conceptMarkdown,_that.useCaseMarkdown,_that.walkthroughBlocks,_that.exercises,_that.estMinutes,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String moduleId,  int sortOrder,  String title,  String conceptMarkdown,  String useCaseMarkdown,  List<WalkthroughBlock> walkthroughBlocks,  List<Exercise> exercises,  int estMinutes,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _Topic() when $default != null:
return $default(_that.id,_that.moduleId,_that.sortOrder,_that.title,_that.conceptMarkdown,_that.useCaseMarkdown,_that.walkthroughBlocks,_that.exercises,_that.estMinutes,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Topic implements Topic {
  const _Topic({required this.id, required this.moduleId, required this.sortOrder, required this.title, required this.conceptMarkdown, required this.useCaseMarkdown, required final  List<WalkthroughBlock> walkthroughBlocks, required final  List<Exercise> exercises, this.estMinutes = 3, final  List<String> tags = const <String>[]}): _walkthroughBlocks = walkthroughBlocks,_exercises = exercises,_tags = tags;
  factory _Topic.fromJson(Map<String, dynamic> json) => _$TopicFromJson(json);

@override final  String id;
@override final  String moduleId;
@override final  int sortOrder;
@override final  String title;
@override final  String conceptMarkdown;
@override final  String useCaseMarkdown;
 final  List<WalkthroughBlock> _walkthroughBlocks;
@override List<WalkthroughBlock> get walkthroughBlocks {
  if (_walkthroughBlocks is EqualUnmodifiableListView) return _walkthroughBlocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_walkthroughBlocks);
}

 final  List<Exercise> _exercises;
@override List<Exercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}

@override@JsonKey() final  int estMinutes;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicCopyWith<_Topic> get copyWith => __$TopicCopyWithImpl<_Topic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Topic&&(identical(other.id, id) || other.id == id)&&(identical(other.moduleId, moduleId) || other.moduleId == moduleId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.title, title) || other.title == title)&&(identical(other.conceptMarkdown, conceptMarkdown) || other.conceptMarkdown == conceptMarkdown)&&(identical(other.useCaseMarkdown, useCaseMarkdown) || other.useCaseMarkdown == useCaseMarkdown)&&const DeepCollectionEquality().equals(other._walkthroughBlocks, _walkthroughBlocks)&&const DeepCollectionEquality().equals(other._exercises, _exercises)&&(identical(other.estMinutes, estMinutes) || other.estMinutes == estMinutes)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,moduleId,sortOrder,title,conceptMarkdown,useCaseMarkdown,const DeepCollectionEquality().hash(_walkthroughBlocks),const DeepCollectionEquality().hash(_exercises),estMinutes,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Topic(id: $id, moduleId: $moduleId, sortOrder: $sortOrder, title: $title, conceptMarkdown: $conceptMarkdown, useCaseMarkdown: $useCaseMarkdown, walkthroughBlocks: $walkthroughBlocks, exercises: $exercises, estMinutes: $estMinutes, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$TopicCopyWith<$Res> implements $TopicCopyWith<$Res> {
  factory _$TopicCopyWith(_Topic value, $Res Function(_Topic) _then) = __$TopicCopyWithImpl;
@override @useResult
$Res call({
 String id, String moduleId, int sortOrder, String title, String conceptMarkdown, String useCaseMarkdown, List<WalkthroughBlock> walkthroughBlocks, List<Exercise> exercises, int estMinutes, List<String> tags
});




}
/// @nodoc
class __$TopicCopyWithImpl<$Res>
    implements _$TopicCopyWith<$Res> {
  __$TopicCopyWithImpl(this._self, this._then);

  final _Topic _self;
  final $Res Function(_Topic) _then;

/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? moduleId = null,Object? sortOrder = null,Object? title = null,Object? conceptMarkdown = null,Object? useCaseMarkdown = null,Object? walkthroughBlocks = null,Object? exercises = null,Object? estMinutes = null,Object? tags = null,}) {
  return _then(_Topic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,moduleId: null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,conceptMarkdown: null == conceptMarkdown ? _self.conceptMarkdown : conceptMarkdown // ignore: cast_nullable_to_non_nullable
as String,useCaseMarkdown: null == useCaseMarkdown ? _self.useCaseMarkdown : useCaseMarkdown // ignore: cast_nullable_to_non_nullable
as String,walkthroughBlocks: null == walkthroughBlocks ? _self._walkthroughBlocks : walkthroughBlocks // ignore: cast_nullable_to_non_nullable
as List<WalkthroughBlock>,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<Exercise>,estMinutes: null == estMinutes ? _self.estMinutes : estMinutes // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
