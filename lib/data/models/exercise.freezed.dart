// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
Exercise _$ExerciseFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'mcq':
          return ExerciseMcq.fromJson(
            json
          );
                case 'fill_blank':
          return ExerciseFillBlank.fromJson(
            json
          );
                case 'type_line':
          return ExerciseTypeLine.fromJson(
            json
          );
                case 'numeric':
          return ExerciseNumeric.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'Exercise',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$Exercise {

 String get id; String get topicId; String get explanationMd; int get difficulty; List<String> get tags;
/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseCopyWith<Exercise> get copyWith => _$ExerciseCopyWithImpl<Exercise>(this as Exercise, _$identity);

  /// Serializes this Exercise to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Exercise&&(identical(other.id, id) || other.id == id)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.explanationMd, explanationMd) || other.explanationMd == explanationMd)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topicId,explanationMd,difficulty,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'Exercise(id: $id, topicId: $topicId, explanationMd: $explanationMd, difficulty: $difficulty, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $ExerciseCopyWith<$Res>  {
  factory $ExerciseCopyWith(Exercise value, $Res Function(Exercise) _then) = _$ExerciseCopyWithImpl;
@useResult
$Res call({
 String id, String topicId, String explanationMd, int difficulty, List<String> tags
});




}
/// @nodoc
class _$ExerciseCopyWithImpl<$Res>
    implements $ExerciseCopyWith<$Res> {
  _$ExerciseCopyWithImpl(this._self, this._then);

  final Exercise _self;
  final $Res Function(Exercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? topicId = null,Object? explanationMd = null,Object? difficulty = null,Object? tags = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,explanationMd: null == explanationMd ? _self.explanationMd : explanationMd // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Exercise].
extension ExercisePatterns on Exercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExerciseMcq value)?  mcq,TResult Function( ExerciseFillBlank value)?  fillBlank,TResult Function( ExerciseTypeLine value)?  typeLine,TResult Function( ExerciseNumeric value)?  numeric,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExerciseMcq() when mcq != null:
return mcq(_that);case ExerciseFillBlank() when fillBlank != null:
return fillBlank(_that);case ExerciseTypeLine() when typeLine != null:
return typeLine(_that);case ExerciseNumeric() when numeric != null:
return numeric(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExerciseMcq value)  mcq,required TResult Function( ExerciseFillBlank value)  fillBlank,required TResult Function( ExerciseTypeLine value)  typeLine,required TResult Function( ExerciseNumeric value)  numeric,}){
final _that = this;
switch (_that) {
case ExerciseMcq():
return mcq(_that);case ExerciseFillBlank():
return fillBlank(_that);case ExerciseTypeLine():
return typeLine(_that);case ExerciseNumeric():
return numeric(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExerciseMcq value)?  mcq,TResult? Function( ExerciseFillBlank value)?  fillBlank,TResult? Function( ExerciseTypeLine value)?  typeLine,TResult? Function( ExerciseNumeric value)?  numeric,}){
final _that = this;
switch (_that) {
case ExerciseMcq() when mcq != null:
return mcq(_that);case ExerciseFillBlank() when fillBlank != null:
return fillBlank(_that);case ExerciseTypeLine() when typeLine != null:
return typeLine(_that);case ExerciseNumeric() when numeric != null:
return numeric(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  String topicId,  String promptMd,  String? supportingCode,  String? supportingLatex,  List<String> options,  List<int> correctIndices,  String explanationMd,  int difficulty,  List<String> tags)?  mcq,TResult Function( String id,  String topicId,  String templateMd,  List<FillBlank> blanks,  String explanationMd,  int difficulty,  List<String> tags)?  fillBlank,TResult Function( String id,  String topicId,  String promptMd,  String? supportingMd,  String expected,  List<String> normalizers,  String explanationMd,  int difficulty,  List<String> tags)?  typeLine,TResult Function( String id,  String topicId,  String promptMd,  String? supportingMd,  double expected,  double tolerance,  String? unit,  String explanationMd,  int difficulty,  List<String> tags)?  numeric,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExerciseMcq() when mcq != null:
return mcq(_that.id,_that.topicId,_that.promptMd,_that.supportingCode,_that.supportingLatex,_that.options,_that.correctIndices,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseFillBlank() when fillBlank != null:
return fillBlank(_that.id,_that.topicId,_that.templateMd,_that.blanks,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseTypeLine() when typeLine != null:
return typeLine(_that.id,_that.topicId,_that.promptMd,_that.supportingMd,_that.expected,_that.normalizers,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseNumeric() when numeric != null:
return numeric(_that.id,_that.topicId,_that.promptMd,_that.supportingMd,_that.expected,_that.tolerance,_that.unit,_that.explanationMd,_that.difficulty,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  String topicId,  String promptMd,  String? supportingCode,  String? supportingLatex,  List<String> options,  List<int> correctIndices,  String explanationMd,  int difficulty,  List<String> tags)  mcq,required TResult Function( String id,  String topicId,  String templateMd,  List<FillBlank> blanks,  String explanationMd,  int difficulty,  List<String> tags)  fillBlank,required TResult Function( String id,  String topicId,  String promptMd,  String? supportingMd,  String expected,  List<String> normalizers,  String explanationMd,  int difficulty,  List<String> tags)  typeLine,required TResult Function( String id,  String topicId,  String promptMd,  String? supportingMd,  double expected,  double tolerance,  String? unit,  String explanationMd,  int difficulty,  List<String> tags)  numeric,}) {final _that = this;
switch (_that) {
case ExerciseMcq():
return mcq(_that.id,_that.topicId,_that.promptMd,_that.supportingCode,_that.supportingLatex,_that.options,_that.correctIndices,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseFillBlank():
return fillBlank(_that.id,_that.topicId,_that.templateMd,_that.blanks,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseTypeLine():
return typeLine(_that.id,_that.topicId,_that.promptMd,_that.supportingMd,_that.expected,_that.normalizers,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseNumeric():
return numeric(_that.id,_that.topicId,_that.promptMd,_that.supportingMd,_that.expected,_that.tolerance,_that.unit,_that.explanationMd,_that.difficulty,_that.tags);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  String topicId,  String promptMd,  String? supportingCode,  String? supportingLatex,  List<String> options,  List<int> correctIndices,  String explanationMd,  int difficulty,  List<String> tags)?  mcq,TResult? Function( String id,  String topicId,  String templateMd,  List<FillBlank> blanks,  String explanationMd,  int difficulty,  List<String> tags)?  fillBlank,TResult? Function( String id,  String topicId,  String promptMd,  String? supportingMd,  String expected,  List<String> normalizers,  String explanationMd,  int difficulty,  List<String> tags)?  typeLine,TResult? Function( String id,  String topicId,  String promptMd,  String? supportingMd,  double expected,  double tolerance,  String? unit,  String explanationMd,  int difficulty,  List<String> tags)?  numeric,}) {final _that = this;
switch (_that) {
case ExerciseMcq() when mcq != null:
return mcq(_that.id,_that.topicId,_that.promptMd,_that.supportingCode,_that.supportingLatex,_that.options,_that.correctIndices,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseFillBlank() when fillBlank != null:
return fillBlank(_that.id,_that.topicId,_that.templateMd,_that.blanks,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseTypeLine() when typeLine != null:
return typeLine(_that.id,_that.topicId,_that.promptMd,_that.supportingMd,_that.expected,_that.normalizers,_that.explanationMd,_that.difficulty,_that.tags);case ExerciseNumeric() when numeric != null:
return numeric(_that.id,_that.topicId,_that.promptMd,_that.supportingMd,_that.expected,_that.tolerance,_that.unit,_that.explanationMd,_that.difficulty,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ExerciseMcq implements Exercise {
  const ExerciseMcq({required this.id, required this.topicId, required this.promptMd, this.supportingCode, this.supportingLatex, required final  List<String> options, required final  List<int> correctIndices, required this.explanationMd, this.difficulty = 2, final  List<String> tags = const <String>[], final  String? $type}): _options = options,_correctIndices = correctIndices,_tags = tags,$type = $type ?? 'mcq';
  factory ExerciseMcq.fromJson(Map<String, dynamic> json) => _$ExerciseMcqFromJson(json);

@override final  String id;
@override final  String topicId;
 final  String promptMd;
 final  String? supportingCode;
 final  String? supportingLatex;
 final  List<String> _options;
 List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<int> _correctIndices;
 List<int> get correctIndices {
  if (_correctIndices is EqualUnmodifiableListView) return _correctIndices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_correctIndices);
}

@override final  String explanationMd;
@override@JsonKey() final  int difficulty;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseMcqCopyWith<ExerciseMcq> get copyWith => _$ExerciseMcqCopyWithImpl<ExerciseMcq>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseMcqToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseMcq&&(identical(other.id, id) || other.id == id)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.promptMd, promptMd) || other.promptMd == promptMd)&&(identical(other.supportingCode, supportingCode) || other.supportingCode == supportingCode)&&(identical(other.supportingLatex, supportingLatex) || other.supportingLatex == supportingLatex)&&const DeepCollectionEquality().equals(other._options, _options)&&const DeepCollectionEquality().equals(other._correctIndices, _correctIndices)&&(identical(other.explanationMd, explanationMd) || other.explanationMd == explanationMd)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topicId,promptMd,supportingCode,supportingLatex,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_correctIndices),explanationMd,difficulty,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Exercise.mcq(id: $id, topicId: $topicId, promptMd: $promptMd, supportingCode: $supportingCode, supportingLatex: $supportingLatex, options: $options, correctIndices: $correctIndices, explanationMd: $explanationMd, difficulty: $difficulty, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $ExerciseMcqCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ExerciseMcqCopyWith(ExerciseMcq value, $Res Function(ExerciseMcq) _then) = _$ExerciseMcqCopyWithImpl;
@override @useResult
$Res call({
 String id, String topicId, String promptMd, String? supportingCode, String? supportingLatex, List<String> options, List<int> correctIndices, String explanationMd, int difficulty, List<String> tags
});




}
/// @nodoc
class _$ExerciseMcqCopyWithImpl<$Res>
    implements $ExerciseMcqCopyWith<$Res> {
  _$ExerciseMcqCopyWithImpl(this._self, this._then);

  final ExerciseMcq _self;
  final $Res Function(ExerciseMcq) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topicId = null,Object? promptMd = null,Object? supportingCode = freezed,Object? supportingLatex = freezed,Object? options = null,Object? correctIndices = null,Object? explanationMd = null,Object? difficulty = null,Object? tags = null,}) {
  return _then(ExerciseMcq(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,promptMd: null == promptMd ? _self.promptMd : promptMd // ignore: cast_nullable_to_non_nullable
as String,supportingCode: freezed == supportingCode ? _self.supportingCode : supportingCode // ignore: cast_nullable_to_non_nullable
as String?,supportingLatex: freezed == supportingLatex ? _self.supportingLatex : supportingLatex // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,correctIndices: null == correctIndices ? _self._correctIndices : correctIndices // ignore: cast_nullable_to_non_nullable
as List<int>,explanationMd: null == explanationMd ? _self.explanationMd : explanationMd // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ExerciseFillBlank implements Exercise {
  const ExerciseFillBlank({required this.id, required this.topicId, required this.templateMd, required final  List<FillBlank> blanks, required this.explanationMd, this.difficulty = 2, final  List<String> tags = const <String>[], final  String? $type}): _blanks = blanks,_tags = tags,$type = $type ?? 'fill_blank';
  factory ExerciseFillBlank.fromJson(Map<String, dynamic> json) => _$ExerciseFillBlankFromJson(json);

@override final  String id;
@override final  String topicId;
 final  String templateMd;
 final  List<FillBlank> _blanks;
 List<FillBlank> get blanks {
  if (_blanks is EqualUnmodifiableListView) return _blanks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blanks);
}

@override final  String explanationMd;
@override@JsonKey() final  int difficulty;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseFillBlankCopyWith<ExerciseFillBlank> get copyWith => _$ExerciseFillBlankCopyWithImpl<ExerciseFillBlank>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseFillBlankToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseFillBlank&&(identical(other.id, id) || other.id == id)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.templateMd, templateMd) || other.templateMd == templateMd)&&const DeepCollectionEquality().equals(other._blanks, _blanks)&&(identical(other.explanationMd, explanationMd) || other.explanationMd == explanationMd)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topicId,templateMd,const DeepCollectionEquality().hash(_blanks),explanationMd,difficulty,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Exercise.fillBlank(id: $id, topicId: $topicId, templateMd: $templateMd, blanks: $blanks, explanationMd: $explanationMd, difficulty: $difficulty, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $ExerciseFillBlankCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ExerciseFillBlankCopyWith(ExerciseFillBlank value, $Res Function(ExerciseFillBlank) _then) = _$ExerciseFillBlankCopyWithImpl;
@override @useResult
$Res call({
 String id, String topicId, String templateMd, List<FillBlank> blanks, String explanationMd, int difficulty, List<String> tags
});




}
/// @nodoc
class _$ExerciseFillBlankCopyWithImpl<$Res>
    implements $ExerciseFillBlankCopyWith<$Res> {
  _$ExerciseFillBlankCopyWithImpl(this._self, this._then);

  final ExerciseFillBlank _self;
  final $Res Function(ExerciseFillBlank) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topicId = null,Object? templateMd = null,Object? blanks = null,Object? explanationMd = null,Object? difficulty = null,Object? tags = null,}) {
  return _then(ExerciseFillBlank(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,templateMd: null == templateMd ? _self.templateMd : templateMd // ignore: cast_nullable_to_non_nullable
as String,blanks: null == blanks ? _self._blanks : blanks // ignore: cast_nullable_to_non_nullable
as List<FillBlank>,explanationMd: null == explanationMd ? _self.explanationMd : explanationMd // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ExerciseTypeLine implements Exercise {
  const ExerciseTypeLine({required this.id, required this.topicId, required this.promptMd, this.supportingMd, required this.expected, final  List<String> normalizers = const <String>['whitespace', 'quote_style'], required this.explanationMd, this.difficulty = 2, final  List<String> tags = const <String>[], final  String? $type}): _normalizers = normalizers,_tags = tags,$type = $type ?? 'type_line';
  factory ExerciseTypeLine.fromJson(Map<String, dynamic> json) => _$ExerciseTypeLineFromJson(json);

@override final  String id;
@override final  String topicId;
 final  String promptMd;
 final  String? supportingMd;
 final  String expected;
 final  List<String> _normalizers;
@JsonKey() List<String> get normalizers {
  if (_normalizers is EqualUnmodifiableListView) return _normalizers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_normalizers);
}

@override final  String explanationMd;
@override@JsonKey() final  int difficulty;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseTypeLineCopyWith<ExerciseTypeLine> get copyWith => _$ExerciseTypeLineCopyWithImpl<ExerciseTypeLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseTypeLineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseTypeLine&&(identical(other.id, id) || other.id == id)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.promptMd, promptMd) || other.promptMd == promptMd)&&(identical(other.supportingMd, supportingMd) || other.supportingMd == supportingMd)&&(identical(other.expected, expected) || other.expected == expected)&&const DeepCollectionEquality().equals(other._normalizers, _normalizers)&&(identical(other.explanationMd, explanationMd) || other.explanationMd == explanationMd)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topicId,promptMd,supportingMd,expected,const DeepCollectionEquality().hash(_normalizers),explanationMd,difficulty,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Exercise.typeLine(id: $id, topicId: $topicId, promptMd: $promptMd, supportingMd: $supportingMd, expected: $expected, normalizers: $normalizers, explanationMd: $explanationMd, difficulty: $difficulty, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $ExerciseTypeLineCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ExerciseTypeLineCopyWith(ExerciseTypeLine value, $Res Function(ExerciseTypeLine) _then) = _$ExerciseTypeLineCopyWithImpl;
@override @useResult
$Res call({
 String id, String topicId, String promptMd, String? supportingMd, String expected, List<String> normalizers, String explanationMd, int difficulty, List<String> tags
});




}
/// @nodoc
class _$ExerciseTypeLineCopyWithImpl<$Res>
    implements $ExerciseTypeLineCopyWith<$Res> {
  _$ExerciseTypeLineCopyWithImpl(this._self, this._then);

  final ExerciseTypeLine _self;
  final $Res Function(ExerciseTypeLine) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topicId = null,Object? promptMd = null,Object? supportingMd = freezed,Object? expected = null,Object? normalizers = null,Object? explanationMd = null,Object? difficulty = null,Object? tags = null,}) {
  return _then(ExerciseTypeLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,promptMd: null == promptMd ? _self.promptMd : promptMd // ignore: cast_nullable_to_non_nullable
as String,supportingMd: freezed == supportingMd ? _self.supportingMd : supportingMd // ignore: cast_nullable_to_non_nullable
as String?,expected: null == expected ? _self.expected : expected // ignore: cast_nullable_to_non_nullable
as String,normalizers: null == normalizers ? _self._normalizers : normalizers // ignore: cast_nullable_to_non_nullable
as List<String>,explanationMd: null == explanationMd ? _self.explanationMd : explanationMd // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ExerciseNumeric implements Exercise {
  const ExerciseNumeric({required this.id, required this.topicId, required this.promptMd, this.supportingMd, required this.expected, this.tolerance = 0.0, this.unit, required this.explanationMd, this.difficulty = 2, final  List<String> tags = const <String>[], final  String? $type}): _tags = tags,$type = $type ?? 'numeric';
  factory ExerciseNumeric.fromJson(Map<String, dynamic> json) => _$ExerciseNumericFromJson(json);

@override final  String id;
@override final  String topicId;
 final  String promptMd;
 final  String? supportingMd;
 final  double expected;
@JsonKey() final  double tolerance;
 final  String? unit;
@override final  String explanationMd;
@override@JsonKey() final  int difficulty;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseNumericCopyWith<ExerciseNumeric> get copyWith => _$ExerciseNumericCopyWithImpl<ExerciseNumeric>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseNumericToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseNumeric&&(identical(other.id, id) || other.id == id)&&(identical(other.topicId, topicId) || other.topicId == topicId)&&(identical(other.promptMd, promptMd) || other.promptMd == promptMd)&&(identical(other.supportingMd, supportingMd) || other.supportingMd == supportingMd)&&(identical(other.expected, expected) || other.expected == expected)&&(identical(other.tolerance, tolerance) || other.tolerance == tolerance)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.explanationMd, explanationMd) || other.explanationMd == explanationMd)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topicId,promptMd,supportingMd,expected,tolerance,unit,explanationMd,difficulty,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Exercise.numeric(id: $id, topicId: $topicId, promptMd: $promptMd, supportingMd: $supportingMd, expected: $expected, tolerance: $tolerance, unit: $unit, explanationMd: $explanationMd, difficulty: $difficulty, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $ExerciseNumericCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ExerciseNumericCopyWith(ExerciseNumeric value, $Res Function(ExerciseNumeric) _then) = _$ExerciseNumericCopyWithImpl;
@override @useResult
$Res call({
 String id, String topicId, String promptMd, String? supportingMd, double expected, double tolerance, String? unit, String explanationMd, int difficulty, List<String> tags
});




}
/// @nodoc
class _$ExerciseNumericCopyWithImpl<$Res>
    implements $ExerciseNumericCopyWith<$Res> {
  _$ExerciseNumericCopyWithImpl(this._self, this._then);

  final ExerciseNumeric _self;
  final $Res Function(ExerciseNumeric) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topicId = null,Object? promptMd = null,Object? supportingMd = freezed,Object? expected = null,Object? tolerance = null,Object? unit = freezed,Object? explanationMd = null,Object? difficulty = null,Object? tags = null,}) {
  return _then(ExerciseNumeric(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topicId: null == topicId ? _self.topicId : topicId // ignore: cast_nullable_to_non_nullable
as String,promptMd: null == promptMd ? _self.promptMd : promptMd // ignore: cast_nullable_to_non_nullable
as String,supportingMd: freezed == supportingMd ? _self.supportingMd : supportingMd // ignore: cast_nullable_to_non_nullable
as String?,expected: null == expected ? _self.expected : expected // ignore: cast_nullable_to_non_nullable
as double,tolerance: null == tolerance ? _self.tolerance : tolerance // ignore: cast_nullable_to_non_nullable
as double,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,explanationMd: null == explanationMd ? _self.explanationMd : explanationMd // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$FillBlank {

 int get index; List<String> get accepts; bool get caseSensitive;
/// Create a copy of FillBlank
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FillBlankCopyWith<FillBlank> get copyWith => _$FillBlankCopyWithImpl<FillBlank>(this as FillBlank, _$identity);

  /// Serializes this FillBlank to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FillBlank&&(identical(other.index, index) || other.index == index)&&const DeepCollectionEquality().equals(other.accepts, accepts)&&(identical(other.caseSensitive, caseSensitive) || other.caseSensitive == caseSensitive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,const DeepCollectionEquality().hash(accepts),caseSensitive);

@override
String toString() {
  return 'FillBlank(index: $index, accepts: $accepts, caseSensitive: $caseSensitive)';
}


}

/// @nodoc
abstract mixin class $FillBlankCopyWith<$Res>  {
  factory $FillBlankCopyWith(FillBlank value, $Res Function(FillBlank) _then) = _$FillBlankCopyWithImpl;
@useResult
$Res call({
 int index, List<String> accepts, bool caseSensitive
});




}
/// @nodoc
class _$FillBlankCopyWithImpl<$Res>
    implements $FillBlankCopyWith<$Res> {
  _$FillBlankCopyWithImpl(this._self, this._then);

  final FillBlank _self;
  final $Res Function(FillBlank) _then;

/// Create a copy of FillBlank
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? accepts = null,Object? caseSensitive = null,}) {
  return _then(_self.copyWith(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,accepts: null == accepts ? _self.accepts : accepts // ignore: cast_nullable_to_non_nullable
as List<String>,caseSensitive: null == caseSensitive ? _self.caseSensitive : caseSensitive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FillBlank].
extension FillBlankPatterns on FillBlank {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FillBlank value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FillBlank() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FillBlank value)  $default,){
final _that = this;
switch (_that) {
case _FillBlank():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FillBlank value)?  $default,){
final _that = this;
switch (_that) {
case _FillBlank() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  List<String> accepts,  bool caseSensitive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FillBlank() when $default != null:
return $default(_that.index,_that.accepts,_that.caseSensitive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  List<String> accepts,  bool caseSensitive)  $default,) {final _that = this;
switch (_that) {
case _FillBlank():
return $default(_that.index,_that.accepts,_that.caseSensitive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  List<String> accepts,  bool caseSensitive)?  $default,) {final _that = this;
switch (_that) {
case _FillBlank() when $default != null:
return $default(_that.index,_that.accepts,_that.caseSensitive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FillBlank implements FillBlank {
  const _FillBlank({required this.index, required final  List<String> accepts, this.caseSensitive = false}): _accepts = accepts;
  factory _FillBlank.fromJson(Map<String, dynamic> json) => _$FillBlankFromJson(json);

@override final  int index;
 final  List<String> _accepts;
@override List<String> get accepts {
  if (_accepts is EqualUnmodifiableListView) return _accepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accepts);
}

@override@JsonKey() final  bool caseSensitive;

/// Create a copy of FillBlank
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FillBlankCopyWith<_FillBlank> get copyWith => __$FillBlankCopyWithImpl<_FillBlank>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FillBlankToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FillBlank&&(identical(other.index, index) || other.index == index)&&const DeepCollectionEquality().equals(other._accepts, _accepts)&&(identical(other.caseSensitive, caseSensitive) || other.caseSensitive == caseSensitive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,const DeepCollectionEquality().hash(_accepts),caseSensitive);

@override
String toString() {
  return 'FillBlank(index: $index, accepts: $accepts, caseSensitive: $caseSensitive)';
}


}

/// @nodoc
abstract mixin class _$FillBlankCopyWith<$Res> implements $FillBlankCopyWith<$Res> {
  factory _$FillBlankCopyWith(_FillBlank value, $Res Function(_FillBlank) _then) = __$FillBlankCopyWithImpl;
@override @useResult
$Res call({
 int index, List<String> accepts, bool caseSensitive
});




}
/// @nodoc
class __$FillBlankCopyWithImpl<$Res>
    implements _$FillBlankCopyWith<$Res> {
  __$FillBlankCopyWithImpl(this._self, this._then);

  final _FillBlank _self;
  final $Res Function(_FillBlank) _then;

/// Create a copy of FillBlank
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? accepts = null,Object? caseSensitive = null,}) {
  return _then(_FillBlank(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,accepts: null == accepts ? _self._accepts : accepts // ignore: cast_nullable_to_non_nullable
as List<String>,caseSensitive: null == caseSensitive ? _self.caseSensitive : caseSensitive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
