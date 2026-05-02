// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_bundle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentBundle {

 Domain get domain; List<Module> get modules;
/// Create a copy of ContentBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentBundleCopyWith<ContentBundle> get copyWith => _$ContentBundleCopyWithImpl<ContentBundle>(this as ContentBundle, _$identity);

  /// Serializes this ContentBundle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentBundle&&(identical(other.domain, domain) || other.domain == domain)&&const DeepCollectionEquality().equals(other.modules, modules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,domain,const DeepCollectionEquality().hash(modules));

@override
String toString() {
  return 'ContentBundle(domain: $domain, modules: $modules)';
}


}

/// @nodoc
abstract mixin class $ContentBundleCopyWith<$Res>  {
  factory $ContentBundleCopyWith(ContentBundle value, $Res Function(ContentBundle) _then) = _$ContentBundleCopyWithImpl;
@useResult
$Res call({
 Domain domain, List<Module> modules
});


$DomainCopyWith<$Res> get domain;

}
/// @nodoc
class _$ContentBundleCopyWithImpl<$Res>
    implements $ContentBundleCopyWith<$Res> {
  _$ContentBundleCopyWithImpl(this._self, this._then);

  final ContentBundle _self;
  final $Res Function(ContentBundle) _then;

/// Create a copy of ContentBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? domain = null,Object? modules = null,}) {
  return _then(_self.copyWith(
domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as Domain,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<Module>,
  ));
}
/// Create a copy of ContentBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DomainCopyWith<$Res> get domain {
  
  return $DomainCopyWith<$Res>(_self.domain, (value) {
    return _then(_self.copyWith(domain: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContentBundle].
extension ContentBundlePatterns on ContentBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentBundle value)  $default,){
final _that = this;
switch (_that) {
case _ContentBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentBundle value)?  $default,){
final _that = this;
switch (_that) {
case _ContentBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Domain domain,  List<Module> modules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentBundle() when $default != null:
return $default(_that.domain,_that.modules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Domain domain,  List<Module> modules)  $default,) {final _that = this;
switch (_that) {
case _ContentBundle():
return $default(_that.domain,_that.modules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Domain domain,  List<Module> modules)?  $default,) {final _that = this;
switch (_that) {
case _ContentBundle() when $default != null:
return $default(_that.domain,_that.modules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentBundle implements ContentBundle {
  const _ContentBundle({required this.domain, required final  List<Module> modules}): _modules = modules;
  factory _ContentBundle.fromJson(Map<String, dynamic> json) => _$ContentBundleFromJson(json);

@override final  Domain domain;
 final  List<Module> _modules;
@override List<Module> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}


/// Create a copy of ContentBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentBundleCopyWith<_ContentBundle> get copyWith => __$ContentBundleCopyWithImpl<_ContentBundle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentBundleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentBundle&&(identical(other.domain, domain) || other.domain == domain)&&const DeepCollectionEquality().equals(other._modules, _modules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,domain,const DeepCollectionEquality().hash(_modules));

@override
String toString() {
  return 'ContentBundle(domain: $domain, modules: $modules)';
}


}

/// @nodoc
abstract mixin class _$ContentBundleCopyWith<$Res> implements $ContentBundleCopyWith<$Res> {
  factory _$ContentBundleCopyWith(_ContentBundle value, $Res Function(_ContentBundle) _then) = __$ContentBundleCopyWithImpl;
@override @useResult
$Res call({
 Domain domain, List<Module> modules
});


@override $DomainCopyWith<$Res> get domain;

}
/// @nodoc
class __$ContentBundleCopyWithImpl<$Res>
    implements _$ContentBundleCopyWith<$Res> {
  __$ContentBundleCopyWithImpl(this._self, this._then);

  final _ContentBundle _self;
  final $Res Function(_ContentBundle) _then;

/// Create a copy of ContentBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? domain = null,Object? modules = null,}) {
  return _then(_ContentBundle(
domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as Domain,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<Module>,
  ));
}

/// Create a copy of ContentBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DomainCopyWith<$Res> get domain {
  
  return $DomainCopyWith<$Res>(_self.domain, (value) {
    return _then(_self.copyWith(domain: value));
  });
}
}

// dart format on
