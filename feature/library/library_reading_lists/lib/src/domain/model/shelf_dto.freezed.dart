// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shelf_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShelfDto {

 int get id; String get name; ShelfCoverDto get cover; int get comics; bool get public;
/// Create a copy of ShelfDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShelfDtoCopyWith<ShelfDto> get copyWith => _$ShelfDtoCopyWithImpl<ShelfDto>(this as ShelfDto, _$identity);

  /// Serializes this ShelfDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShelfDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShelfDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.comics, _this.comics) || other.comics == _this.comics)&&(identical(other.public, _this.public) || other.public == _this.public));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShelfDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.cover,_this.comics,_this.public);
}

@override
String toString() {
  final _this = this as ShelfDto;
  return 'ShelfDto(id: ${_this.id}, name: ${_this.name}, cover: ${_this.cover}, comics: ${_this.comics}, public: ${_this.public})';
}


}

/// @nodoc
abstract mixin class $ShelfDtoCopyWith<$Res>  {
  factory $ShelfDtoCopyWith(ShelfDto value, $Res Function(ShelfDto) _then) = _$ShelfDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, ShelfCoverDto cover, int comics, bool public
});


$ShelfCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$ShelfDtoCopyWithImpl<$Res>
    implements $ShelfDtoCopyWith<$Res> {
  _$ShelfDtoCopyWithImpl(this._self, this._then);

  final ShelfDto _self;
  final $Res Function(ShelfDto) _then;

/// Create a copy of ShelfDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? cover = null,Object? comics = null,Object? public = null,}) {
  return _then(ShelfDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ShelfCoverDto,comics: null == comics ? _self.comics : comics // ignore: cast_nullable_to_non_nullable
as int,public: null == public ? _self.public : public // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ShelfDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfCoverDtoCopyWith<$Res> get cover {
  
  return $ShelfCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShelfDto].
extension ShelfDtoPatterns on ShelfDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShelfDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShelfDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShelfDto value)  $default,){
final _that = this;
switch (_that) {
case _ShelfDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShelfDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShelfDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  ShelfCoverDto cover,  int comics,  bool public)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShelfDto() when $default != null:
return $default(_that.id,_that.name,_that.cover,_that.comics,_that.public);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  ShelfCoverDto cover,  int comics,  bool public)  $default,) {final _that = this;
switch (_that) {
case _ShelfDto():
return $default(_that.id,_that.name,_that.cover,_that.comics,_that.public);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  ShelfCoverDto cover,  int comics,  bool public)?  $default,) {final _that = this;
switch (_that) {
case _ShelfDto() when $default != null:
return $default(_that.id,_that.name,_that.cover,_that.comics,_that.public);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ShelfDto implements ShelfDto {
  const _ShelfDto({required this.id, required this.name, required this.cover, required this.comics, required this.public});
  factory _ShelfDto.fromJson(Map<String, dynamic> json) => _$ShelfDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  ShelfCoverDto cover;
@override final  int comics;
@override final  bool public;

/// Create a copy of ShelfDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShelfDtoCopyWith<_ShelfDto> get copyWith => __$ShelfDtoCopyWithImpl<_ShelfDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShelfDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShelfDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.comics, comics) || other.comics == comics)&&(identical(other.public, public) || other.public == public));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,cover,comics,public);
}

@override
String toString() {
    return 'ShelfDto(id: $id, name: $name, cover: $cover, comics: $comics, public: $public)';
}


}

/// @nodoc
abstract mixin class _$ShelfDtoCopyWith<$Res> implements $ShelfDtoCopyWith<$Res> {
  factory _$ShelfDtoCopyWith(_ShelfDto value, $Res Function(_ShelfDto) _then) = __$ShelfDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, ShelfCoverDto cover, int comics, bool public
});


@override $ShelfCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$ShelfDtoCopyWithImpl<$Res>
    implements _$ShelfDtoCopyWith<$Res> {
  __$ShelfDtoCopyWithImpl(this._self, this._then);

  final _ShelfDto _self;
  final $Res Function(_ShelfDto) _then;

/// Create a copy of ShelfDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? cover = null,Object? comics = null,Object? public = null,}) {
  return _then(_ShelfDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ShelfCoverDto,comics: null == comics ? _self.comics : comics // ignore: cast_nullable_to_non_nullable
as int,public: null == public ? _self.public : public // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ShelfDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfCoverDtoCopyWith<$Res> get cover {
  
  return $ShelfCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$ShelfCoverDto {

 String get path; String get variant;
/// Create a copy of ShelfCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShelfCoverDtoCopyWith<ShelfCoverDto> get copyWith => _$ShelfCoverDtoCopyWithImpl<ShelfCoverDto>(this as ShelfCoverDto, _$identity);

  /// Serializes this ShelfCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShelfCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShelfCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShelfCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ShelfCoverDto;
  return 'ShelfCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ShelfCoverDtoCopyWith<$Res>  {
  factory $ShelfCoverDtoCopyWith(ShelfCoverDto value, $Res Function(ShelfCoverDto) _then) = _$ShelfCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ShelfCoverDtoCopyWithImpl<$Res>
    implements $ShelfCoverDtoCopyWith<$Res> {
  _$ShelfCoverDtoCopyWithImpl(this._self, this._then);

  final ShelfCoverDto _self;
  final $Res Function(ShelfCoverDto) _then;

/// Create a copy of ShelfCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ShelfCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShelfCoverDto].
extension ShelfCoverDtoPatterns on ShelfCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShelfCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShelfCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShelfCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _ShelfCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShelfCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShelfCoverDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String variant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShelfCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String variant)  $default,) {final _that = this;
switch (_that) {
case _ShelfCoverDto():
return $default(_that.path,_that.variant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String variant)?  $default,) {final _that = this;
switch (_that) {
case _ShelfCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShelfCoverDto implements ShelfCoverDto {
  const _ShelfCoverDto({required this.path, required this.variant});
  factory _ShelfCoverDto.fromJson(Map<String, dynamic> json) => _$ShelfCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ShelfCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShelfCoverDtoCopyWith<_ShelfCoverDto> get copyWith => __$ShelfCoverDtoCopyWithImpl<_ShelfCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShelfCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShelfCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ShelfCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ShelfCoverDtoCopyWith<$Res> implements $ShelfCoverDtoCopyWith<$Res> {
  factory _$ShelfCoverDtoCopyWith(_ShelfCoverDto value, $Res Function(_ShelfCoverDto) _then) = __$ShelfCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ShelfCoverDtoCopyWithImpl<$Res>
    implements _$ShelfCoverDtoCopyWith<$Res> {
  __$ShelfCoverDtoCopyWithImpl(this._self, this._then);

  final _ShelfCoverDto _self;
  final $Res Function(_ShelfCoverDto) _then;

/// Create a copy of ShelfCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ShelfCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
