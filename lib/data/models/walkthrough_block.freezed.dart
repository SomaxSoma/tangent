// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'walkthrough_block.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
WalkthroughBlock _$WalkthroughBlockFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'text':
          return WalkthroughText.fromJson(
            json
          );
                case 'code':
          return WalkthroughCode.fromJson(
            json
          );
                case 'math':
          return WalkthroughMath.fromJson(
            json
          );
                case 'table':
          return WalkthroughTable.fromJson(
            json
          );
                case 'chart':
          return WalkthroughChart.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'WalkthroughBlock',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$WalkthroughBlock {



  /// Serializes this WalkthroughBlock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalkthroughBlock);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WalkthroughBlock()';
}


}

/// @nodoc
class $WalkthroughBlockCopyWith<$Res>  {
$WalkthroughBlockCopyWith(WalkthroughBlock _, $Res Function(WalkthroughBlock) __);
}


/// Adds pattern-matching-related methods to [WalkthroughBlock].
extension WalkthroughBlockPatterns on WalkthroughBlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WalkthroughText value)?  text,TResult Function( WalkthroughCode value)?  code,TResult Function( WalkthroughMath value)?  math,TResult Function( WalkthroughTable value)?  table,TResult Function( WalkthroughChart value)?  chart,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WalkthroughText() when text != null:
return text(_that);case WalkthroughCode() when code != null:
return code(_that);case WalkthroughMath() when math != null:
return math(_that);case WalkthroughTable() when table != null:
return table(_that);case WalkthroughChart() when chart != null:
return chart(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WalkthroughText value)  text,required TResult Function( WalkthroughCode value)  code,required TResult Function( WalkthroughMath value)  math,required TResult Function( WalkthroughTable value)  table,required TResult Function( WalkthroughChart value)  chart,}){
final _that = this;
switch (_that) {
case WalkthroughText():
return text(_that);case WalkthroughCode():
return code(_that);case WalkthroughMath():
return math(_that);case WalkthroughTable():
return table(_that);case WalkthroughChart():
return chart(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WalkthroughText value)?  text,TResult? Function( WalkthroughCode value)?  code,TResult? Function( WalkthroughMath value)?  math,TResult? Function( WalkthroughTable value)?  table,TResult? Function( WalkthroughChart value)?  chart,}){
final _that = this;
switch (_that) {
case WalkthroughText() when text != null:
return text(_that);case WalkthroughCode() when code != null:
return code(_that);case WalkthroughMath() when math != null:
return math(_that);case WalkthroughTable() when table != null:
return table(_that);case WalkthroughChart() when chart != null:
return chart(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String markdown)?  text,TResult Function( String code,  String language,  Map<String, String> lineAnnotations)?  code,TResult Function( String latex,  String? caption)?  math,TResult Function( List<String> columns,  List<List<String>> rows,  String? caption)?  table,TResult Function( ChartSpec spec)?  chart,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WalkthroughText() when text != null:
return text(_that.markdown);case WalkthroughCode() when code != null:
return code(_that.code,_that.language,_that.lineAnnotations);case WalkthroughMath() when math != null:
return math(_that.latex,_that.caption);case WalkthroughTable() when table != null:
return table(_that.columns,_that.rows,_that.caption);case WalkthroughChart() when chart != null:
return chart(_that.spec);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String markdown)  text,required TResult Function( String code,  String language,  Map<String, String> lineAnnotations)  code,required TResult Function( String latex,  String? caption)  math,required TResult Function( List<String> columns,  List<List<String>> rows,  String? caption)  table,required TResult Function( ChartSpec spec)  chart,}) {final _that = this;
switch (_that) {
case WalkthroughText():
return text(_that.markdown);case WalkthroughCode():
return code(_that.code,_that.language,_that.lineAnnotations);case WalkthroughMath():
return math(_that.latex,_that.caption);case WalkthroughTable():
return table(_that.columns,_that.rows,_that.caption);case WalkthroughChart():
return chart(_that.spec);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String markdown)?  text,TResult? Function( String code,  String language,  Map<String, String> lineAnnotations)?  code,TResult? Function( String latex,  String? caption)?  math,TResult? Function( List<String> columns,  List<List<String>> rows,  String? caption)?  table,TResult? Function( ChartSpec spec)?  chart,}) {final _that = this;
switch (_that) {
case WalkthroughText() when text != null:
return text(_that.markdown);case WalkthroughCode() when code != null:
return code(_that.code,_that.language,_that.lineAnnotations);case WalkthroughMath() when math != null:
return math(_that.latex,_that.caption);case WalkthroughTable() when table != null:
return table(_that.columns,_that.rows,_that.caption);case WalkthroughChart() when chart != null:
return chart(_that.spec);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class WalkthroughText implements WalkthroughBlock {
  const WalkthroughText({required this.markdown, final  String? $type}): $type = $type ?? 'text';
  factory WalkthroughText.fromJson(Map<String, dynamic> json) => _$WalkthroughTextFromJson(json);

 final  String markdown;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalkthroughTextCopyWith<WalkthroughText> get copyWith => _$WalkthroughTextCopyWithImpl<WalkthroughText>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalkthroughTextToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalkthroughText&&(identical(other.markdown, markdown) || other.markdown == markdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,markdown);

@override
String toString() {
  return 'WalkthroughBlock.text(markdown: $markdown)';
}


}

/// @nodoc
abstract mixin class $WalkthroughTextCopyWith<$Res> implements $WalkthroughBlockCopyWith<$Res> {
  factory $WalkthroughTextCopyWith(WalkthroughText value, $Res Function(WalkthroughText) _then) = _$WalkthroughTextCopyWithImpl;
@useResult
$Res call({
 String markdown
});




}
/// @nodoc
class _$WalkthroughTextCopyWithImpl<$Res>
    implements $WalkthroughTextCopyWith<$Res> {
  _$WalkthroughTextCopyWithImpl(this._self, this._then);

  final WalkthroughText _self;
  final $Res Function(WalkthroughText) _then;

/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? markdown = null,}) {
  return _then(WalkthroughText(
markdown: null == markdown ? _self.markdown : markdown // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WalkthroughCode implements WalkthroughBlock {
  const WalkthroughCode({required this.code, this.language = 'python', final  Map<String, String> lineAnnotations = const <String, String>{}, final  String? $type}): _lineAnnotations = lineAnnotations,$type = $type ?? 'code';
  factory WalkthroughCode.fromJson(Map<String, dynamic> json) => _$WalkthroughCodeFromJson(json);

 final  String code;
@JsonKey() final  String language;
 final  Map<String, String> _lineAnnotations;
@JsonKey() Map<String, String> get lineAnnotations {
  if (_lineAnnotations is EqualUnmodifiableMapView) return _lineAnnotations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lineAnnotations);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalkthroughCodeCopyWith<WalkthroughCode> get copyWith => _$WalkthroughCodeCopyWithImpl<WalkthroughCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalkthroughCodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalkthroughCode&&(identical(other.code, code) || other.code == code)&&(identical(other.language, language) || other.language == language)&&const DeepCollectionEquality().equals(other._lineAnnotations, _lineAnnotations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,language,const DeepCollectionEquality().hash(_lineAnnotations));

@override
String toString() {
  return 'WalkthroughBlock.code(code: $code, language: $language, lineAnnotations: $lineAnnotations)';
}


}

/// @nodoc
abstract mixin class $WalkthroughCodeCopyWith<$Res> implements $WalkthroughBlockCopyWith<$Res> {
  factory $WalkthroughCodeCopyWith(WalkthroughCode value, $Res Function(WalkthroughCode) _then) = _$WalkthroughCodeCopyWithImpl;
@useResult
$Res call({
 String code, String language, Map<String, String> lineAnnotations
});




}
/// @nodoc
class _$WalkthroughCodeCopyWithImpl<$Res>
    implements $WalkthroughCodeCopyWith<$Res> {
  _$WalkthroughCodeCopyWithImpl(this._self, this._then);

  final WalkthroughCode _self;
  final $Res Function(WalkthroughCode) _then;

/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? language = null,Object? lineAnnotations = null,}) {
  return _then(WalkthroughCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,lineAnnotations: null == lineAnnotations ? _self._lineAnnotations : lineAnnotations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WalkthroughMath implements WalkthroughBlock {
  const WalkthroughMath({required this.latex, this.caption, final  String? $type}): $type = $type ?? 'math';
  factory WalkthroughMath.fromJson(Map<String, dynamic> json) => _$WalkthroughMathFromJson(json);

 final  String latex;
 final  String? caption;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalkthroughMathCopyWith<WalkthroughMath> get copyWith => _$WalkthroughMathCopyWithImpl<WalkthroughMath>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalkthroughMathToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalkthroughMath&&(identical(other.latex, latex) || other.latex == latex)&&(identical(other.caption, caption) || other.caption == caption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latex,caption);

@override
String toString() {
  return 'WalkthroughBlock.math(latex: $latex, caption: $caption)';
}


}

/// @nodoc
abstract mixin class $WalkthroughMathCopyWith<$Res> implements $WalkthroughBlockCopyWith<$Res> {
  factory $WalkthroughMathCopyWith(WalkthroughMath value, $Res Function(WalkthroughMath) _then) = _$WalkthroughMathCopyWithImpl;
@useResult
$Res call({
 String latex, String? caption
});




}
/// @nodoc
class _$WalkthroughMathCopyWithImpl<$Res>
    implements $WalkthroughMathCopyWith<$Res> {
  _$WalkthroughMathCopyWithImpl(this._self, this._then);

  final WalkthroughMath _self;
  final $Res Function(WalkthroughMath) _then;

/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? latex = null,Object? caption = freezed,}) {
  return _then(WalkthroughMath(
latex: null == latex ? _self.latex : latex // ignore: cast_nullable_to_non_nullable
as String,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WalkthroughTable implements WalkthroughBlock {
  const WalkthroughTable({required final  List<String> columns, required final  List<List<String>> rows, this.caption, final  String? $type}): _columns = columns,_rows = rows,$type = $type ?? 'table';
  factory WalkthroughTable.fromJson(Map<String, dynamic> json) => _$WalkthroughTableFromJson(json);

 final  List<String> _columns;
 List<String> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

 final  List<List<String>> _rows;
 List<List<String>> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

 final  String? caption;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalkthroughTableCopyWith<WalkthroughTable> get copyWith => _$WalkthroughTableCopyWithImpl<WalkthroughTable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalkthroughTableToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalkthroughTable&&const DeepCollectionEquality().equals(other._columns, _columns)&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.caption, caption) || other.caption == caption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_columns),const DeepCollectionEquality().hash(_rows),caption);

@override
String toString() {
  return 'WalkthroughBlock.table(columns: $columns, rows: $rows, caption: $caption)';
}


}

/// @nodoc
abstract mixin class $WalkthroughTableCopyWith<$Res> implements $WalkthroughBlockCopyWith<$Res> {
  factory $WalkthroughTableCopyWith(WalkthroughTable value, $Res Function(WalkthroughTable) _then) = _$WalkthroughTableCopyWithImpl;
@useResult
$Res call({
 List<String> columns, List<List<String>> rows, String? caption
});




}
/// @nodoc
class _$WalkthroughTableCopyWithImpl<$Res>
    implements $WalkthroughTableCopyWith<$Res> {
  _$WalkthroughTableCopyWithImpl(this._self, this._then);

  final WalkthroughTable _self;
  final $Res Function(WalkthroughTable) _then;

/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? columns = null,Object? rows = null,Object? caption = freezed,}) {
  return _then(WalkthroughTable(
columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<String>>,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WalkthroughChart implements WalkthroughBlock {
  const WalkthroughChart({required this.spec, final  String? $type}): $type = $type ?? 'chart';
  factory WalkthroughChart.fromJson(Map<String, dynamic> json) => _$WalkthroughChartFromJson(json);

 final  ChartSpec spec;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalkthroughChartCopyWith<WalkthroughChart> get copyWith => _$WalkthroughChartCopyWithImpl<WalkthroughChart>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalkthroughChartToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalkthroughChart&&(identical(other.spec, spec) || other.spec == spec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spec);

@override
String toString() {
  return 'WalkthroughBlock.chart(spec: $spec)';
}


}

/// @nodoc
abstract mixin class $WalkthroughChartCopyWith<$Res> implements $WalkthroughBlockCopyWith<$Res> {
  factory $WalkthroughChartCopyWith(WalkthroughChart value, $Res Function(WalkthroughChart) _then) = _$WalkthroughChartCopyWithImpl;
@useResult
$Res call({
 ChartSpec spec
});


$ChartSpecCopyWith<$Res> get spec;

}
/// @nodoc
class _$WalkthroughChartCopyWithImpl<$Res>
    implements $WalkthroughChartCopyWith<$Res> {
  _$WalkthroughChartCopyWithImpl(this._self, this._then);

  final WalkthroughChart _self;
  final $Res Function(WalkthroughChart) _then;

/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? spec = null,}) {
  return _then(WalkthroughChart(
spec: null == spec ? _self.spec : spec // ignore: cast_nullable_to_non_nullable
as ChartSpec,
  ));
}

/// Create a copy of WalkthroughBlock
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChartSpecCopyWith<$Res> get spec {
  
  return $ChartSpecCopyWith<$Res>(_self.spec, (value) {
    return _then(_self.copyWith(spec: value));
  });
}
}


/// @nodoc
mixin _$ChartSpec {

 String get kind;// 'line' | 'scatter' | 'bar'
 String get xLabel; String get yLabel; List<List<double>> get series; List<String> get seriesLabels;
/// Create a copy of ChartSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChartSpecCopyWith<ChartSpec> get copyWith => _$ChartSpecCopyWithImpl<ChartSpec>(this as ChartSpec, _$identity);

  /// Serializes this ChartSpec to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChartSpec&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.xLabel, xLabel) || other.xLabel == xLabel)&&(identical(other.yLabel, yLabel) || other.yLabel == yLabel)&&const DeepCollectionEquality().equals(other.series, series)&&const DeepCollectionEquality().equals(other.seriesLabels, seriesLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,xLabel,yLabel,const DeepCollectionEquality().hash(series),const DeepCollectionEquality().hash(seriesLabels));

@override
String toString() {
  return 'ChartSpec(kind: $kind, xLabel: $xLabel, yLabel: $yLabel, series: $series, seriesLabels: $seriesLabels)';
}


}

/// @nodoc
abstract mixin class $ChartSpecCopyWith<$Res>  {
  factory $ChartSpecCopyWith(ChartSpec value, $Res Function(ChartSpec) _then) = _$ChartSpecCopyWithImpl;
@useResult
$Res call({
 String kind, String xLabel, String yLabel, List<List<double>> series, List<String> seriesLabels
});




}
/// @nodoc
class _$ChartSpecCopyWithImpl<$Res>
    implements $ChartSpecCopyWith<$Res> {
  _$ChartSpecCopyWithImpl(this._self, this._then);

  final ChartSpec _self;
  final $Res Function(ChartSpec) _then;

/// Create a copy of ChartSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? xLabel = null,Object? yLabel = null,Object? series = null,Object? seriesLabels = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,xLabel: null == xLabel ? _self.xLabel : xLabel // ignore: cast_nullable_to_non_nullable
as String,yLabel: null == yLabel ? _self.yLabel : yLabel // ignore: cast_nullable_to_non_nullable
as String,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<List<double>>,seriesLabels: null == seriesLabels ? _self.seriesLabels : seriesLabels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChartSpec].
extension ChartSpecPatterns on ChartSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChartSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChartSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChartSpec value)  $default,){
final _that = this;
switch (_that) {
case _ChartSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChartSpec value)?  $default,){
final _that = this;
switch (_that) {
case _ChartSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String xLabel,  String yLabel,  List<List<double>> series,  List<String> seriesLabels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChartSpec() when $default != null:
return $default(_that.kind,_that.xLabel,_that.yLabel,_that.series,_that.seriesLabels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String xLabel,  String yLabel,  List<List<double>> series,  List<String> seriesLabels)  $default,) {final _that = this;
switch (_that) {
case _ChartSpec():
return $default(_that.kind,_that.xLabel,_that.yLabel,_that.series,_that.seriesLabels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String xLabel,  String yLabel,  List<List<double>> series,  List<String> seriesLabels)?  $default,) {final _that = this;
switch (_that) {
case _ChartSpec() when $default != null:
return $default(_that.kind,_that.xLabel,_that.yLabel,_that.series,_that.seriesLabels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChartSpec implements ChartSpec {
  const _ChartSpec({required this.kind, required this.xLabel, required this.yLabel, required final  List<List<double>> series, final  List<String> seriesLabels = const <String>[]}): _series = series,_seriesLabels = seriesLabels;
  factory _ChartSpec.fromJson(Map<String, dynamic> json) => _$ChartSpecFromJson(json);

@override final  String kind;
// 'line' | 'scatter' | 'bar'
@override final  String xLabel;
@override final  String yLabel;
 final  List<List<double>> _series;
@override List<List<double>> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<String> _seriesLabels;
@override@JsonKey() List<String> get seriesLabels {
  if (_seriesLabels is EqualUnmodifiableListView) return _seriesLabels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seriesLabels);
}


/// Create a copy of ChartSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChartSpecCopyWith<_ChartSpec> get copyWith => __$ChartSpecCopyWithImpl<_ChartSpec>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChartSpecToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChartSpec&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.xLabel, xLabel) || other.xLabel == xLabel)&&(identical(other.yLabel, yLabel) || other.yLabel == yLabel)&&const DeepCollectionEquality().equals(other._series, _series)&&const DeepCollectionEquality().equals(other._seriesLabels, _seriesLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,xLabel,yLabel,const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_seriesLabels));

@override
String toString() {
  return 'ChartSpec(kind: $kind, xLabel: $xLabel, yLabel: $yLabel, series: $series, seriesLabels: $seriesLabels)';
}


}

/// @nodoc
abstract mixin class _$ChartSpecCopyWith<$Res> implements $ChartSpecCopyWith<$Res> {
  factory _$ChartSpecCopyWith(_ChartSpec value, $Res Function(_ChartSpec) _then) = __$ChartSpecCopyWithImpl;
@override @useResult
$Res call({
 String kind, String xLabel, String yLabel, List<List<double>> series, List<String> seriesLabels
});




}
/// @nodoc
class __$ChartSpecCopyWithImpl<$Res>
    implements _$ChartSpecCopyWith<$Res> {
  __$ChartSpecCopyWithImpl(this._self, this._then);

  final _ChartSpec _self;
  final $Res Function(_ChartSpec) _then;

/// Create a copy of ChartSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? xLabel = null,Object? yLabel = null,Object? series = null,Object? seriesLabels = null,}) {
  return _then(_ChartSpec(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,xLabel: null == xLabel ? _self.xLabel : xLabel // ignore: cast_nullable_to_non_nullable
as String,yLabel: null == yLabel ? _self.yLabel : yLabel // ignore: cast_nullable_to_non_nullable
as String,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<List<double>>,seriesLabels: null == seriesLabels ? _self._seriesLabels : seriesLabels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
