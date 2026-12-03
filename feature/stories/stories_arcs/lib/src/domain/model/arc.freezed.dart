// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Arc {

 ArcId get id; String get name; ApiImage get banner;
/// Create a copy of Arc
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArcCopyWith<Arc> get copyWith => _$ArcCopyWithImpl<Arc>(this as Arc, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Arc;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Arc&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.banner, _this.banner) || other.banner == _this.banner));
}


@override
int get hashCode {
  final _this = this as Arc;
  return Object.hash(runtimeType,_this.id,_this.name,_this.banner);
}

@override
String toString() {
  final _this = this as Arc;
  return 'Arc(id: ${_this.id}, name: ${_this.name}, banner: ${_this.banner})';
}


}

/// @nodoc
abstract mixin class $ArcCopyWith<$Res>  {
  factory $ArcCopyWith(Arc value, $Res Function(Arc) _then) = _$ArcCopyWithImpl;
@useResult
$Res call({
 ArcId id, String name, ApiImage banner
});




}
/// @nodoc
class _$ArcCopyWithImpl<$Res>
    implements $ArcCopyWith<$Res> {
  _$ArcCopyWithImpl(this._self, this._then);

  final Arc _self;
  final $Res Function(Arc) _then;

/// Create a copy of Arc
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? banner = null,}) {
  return _then(Arc(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ArcId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [Arc].
extension ArcPatterns on Arc {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Arc value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Arc() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Arc value)  $default,){
final _that = this;
switch (_that) {
case _Arc():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Arc value)?  $default,){
final _that = this;
switch (_that) {
case _Arc() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ArcId id,  String name,  ApiImage banner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Arc() when $default != null:
return $default(_that.id,_that.name,_that.banner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ArcId id,  String name,  ApiImage banner)  $default,) {final _that = this;
switch (_that) {
case _Arc():
return $default(_that.id,_that.name,_that.banner);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ArcId id,  String name,  ApiImage banner)?  $default,) {final _that = this;
switch (_that) {
case _Arc() when $default != null:
return $default(_that.id,_that.name,_that.banner);case _:
  return null;

}
}

}

/// @nodoc


class _Arc implements Arc {
  const _Arc({required this.id, required this.name, required this.banner});
  

@override final  ArcId id;
@override final  String name;
@override final  ApiImage banner;

/// Create a copy of Arc
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArcCopyWith<_Arc> get copyWith => __$ArcCopyWithImpl<_Arc>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Arc&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.banner, banner) || other.banner == banner));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,banner);
}

@override
String toString() {
    return 'Arc(id: $id, name: $name, banner: $banner)';
}


}

/// @nodoc
abstract mixin class _$ArcCopyWith<$Res> implements $ArcCopyWith<$Res> {
  factory _$ArcCopyWith(_Arc value, $Res Function(_Arc) _then) = __$ArcCopyWithImpl;
@override @useResult
$Res call({
 ArcId id, String name, ApiImage banner
});




}
/// @nodoc
class __$ArcCopyWithImpl<$Res>
    implements _$ArcCopyWith<$Res> {
  __$ArcCopyWithImpl(this._self, this._then);

  final _Arc _self;
  final $Res Function(_Arc) _then;

/// Create a copy of Arc
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? banner = null,}) {
  return _then(_Arc(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ArcId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

// dart format on
