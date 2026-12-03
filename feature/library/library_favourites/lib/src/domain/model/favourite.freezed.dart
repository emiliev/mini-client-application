// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourite.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Favourite {

 FavouriteId get id; String get title; ApiImage get cover;
/// Create a copy of Favourite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteCopyWith<Favourite> get copyWith => _$FavouriteCopyWithImpl<Favourite>(this as Favourite, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Favourite;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Favourite&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}


@override
int get hashCode {
  final _this = this as Favourite;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover);
}

@override
String toString() {
  final _this = this as Favourite;
  return 'Favourite(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $FavouriteCopyWith<$Res>  {
  factory $FavouriteCopyWith(Favourite value, $Res Function(Favourite) _then) = _$FavouriteCopyWithImpl;
@useResult
$Res call({
 FavouriteId id, String title, ApiImage cover
});




}
/// @nodoc
class _$FavouriteCopyWithImpl<$Res>
    implements $FavouriteCopyWith<$Res> {
  _$FavouriteCopyWithImpl(this._self, this._then);

  final Favourite _self;
  final $Res Function(Favourite) _then;

/// Create a copy of Favourite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,}) {
  return _then(Favourite(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as FavouriteId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [Favourite].
extension FavouritePatterns on Favourite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Favourite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Favourite() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Favourite value)  $default,){
final _that = this;
switch (_that) {
case _Favourite():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Favourite value)?  $default,){
final _that = this;
switch (_that) {
case _Favourite() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FavouriteId id,  String title,  ApiImage cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Favourite() when $default != null:
return $default(_that.id,_that.title,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FavouriteId id,  String title,  ApiImage cover)  $default,) {final _that = this;
switch (_that) {
case _Favourite():
return $default(_that.id,_that.title,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FavouriteId id,  String title,  ApiImage cover)?  $default,) {final _that = this;
switch (_that) {
case _Favourite() when $default != null:
return $default(_that.id,_that.title,_that.cover);case _:
  return null;

}
}

}

/// @nodoc


class _Favourite implements Favourite {
  const _Favourite({required this.id, required this.title, required this.cover});
  

@override final  FavouriteId id;
@override final  String title;
@override final  ApiImage cover;

/// Create a copy of Favourite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteCopyWith<_Favourite> get copyWith => __$FavouriteCopyWithImpl<_Favourite>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Favourite&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover);
}

@override
String toString() {
    return 'Favourite(id: $id, title: $title, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$FavouriteCopyWith<$Res> implements $FavouriteCopyWith<$Res> {
  factory _$FavouriteCopyWith(_Favourite value, $Res Function(_Favourite) _then) = __$FavouriteCopyWithImpl;
@override @useResult
$Res call({
 FavouriteId id, String title, ApiImage cover
});




}
/// @nodoc
class __$FavouriteCopyWithImpl<$Res>
    implements _$FavouriteCopyWith<$Res> {
  __$FavouriteCopyWithImpl(this._self, this._then);

  final _Favourite _self;
  final $Res Function(_Favourite) _then;

/// Create a copy of Favourite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,}) {
  return _then(_Favourite(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as FavouriteId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

// dart format on
