// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopicDto {

 int get id; String get title; TopicPictureDto get picture;
/// Create a copy of TopicDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicDtoCopyWith<TopicDto> get copyWith => _$TopicDtoCopyWithImpl<TopicDto>(this as TopicDto, _$identity);

  /// Serializes this TopicDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TopicDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.picture, _this.picture) || other.picture == _this.picture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TopicDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.picture);
}

@override
String toString() {
  final _this = this as TopicDto;
  return 'TopicDto(id: ${_this.id}, title: ${_this.title}, picture: ${_this.picture})';
}


}

/// @nodoc
abstract mixin class $TopicDtoCopyWith<$Res>  {
  factory $TopicDtoCopyWith(TopicDto value, $Res Function(TopicDto) _then) = _$TopicDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, TopicPictureDto picture
});


$TopicPictureDtoCopyWith<$Res> get picture;

}
/// @nodoc
class _$TopicDtoCopyWithImpl<$Res>
    implements $TopicDtoCopyWith<$Res> {
  _$TopicDtoCopyWithImpl(this._self, this._then);

  final TopicDto _self;
  final $Res Function(TopicDto) _then;

/// Create a copy of TopicDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? picture = null,}) {
  return _then(TopicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,picture: null == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as TopicPictureDto,
  ));
}
/// Create a copy of TopicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TopicPictureDtoCopyWith<$Res> get picture {
  
  return $TopicPictureDtoCopyWith<$Res>(_self.picture, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// Adds pattern-matching-related methods to [TopicDto].
extension TopicDtoPatterns on TopicDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicDto value)  $default,){
final _that = this;
switch (_that) {
case _TopicDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicDto value)?  $default,){
final _that = this;
switch (_that) {
case _TopicDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  TopicPictureDto picture)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicDto() when $default != null:
return $default(_that.id,_that.title,_that.picture);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  TopicPictureDto picture)  $default,) {final _that = this;
switch (_that) {
case _TopicDto():
return $default(_that.id,_that.title,_that.picture);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  TopicPictureDto picture)?  $default,) {final _that = this;
switch (_that) {
case _TopicDto() when $default != null:
return $default(_that.id,_that.title,_that.picture);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TopicDto implements TopicDto {
  const _TopicDto({required this.id, required this.title, required this.picture});
  factory _TopicDto.fromJson(Map<String, dynamic> json) => _$TopicDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  TopicPictureDto picture;

/// Create a copy of TopicDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicDtoCopyWith<_TopicDto> get copyWith => __$TopicDtoCopyWithImpl<_TopicDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.picture, picture) || other.picture == picture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,picture);
}

@override
String toString() {
    return 'TopicDto(id: $id, title: $title, picture: $picture)';
}


}

/// @nodoc
abstract mixin class _$TopicDtoCopyWith<$Res> implements $TopicDtoCopyWith<$Res> {
  factory _$TopicDtoCopyWith(_TopicDto value, $Res Function(_TopicDto) _then) = __$TopicDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, TopicPictureDto picture
});


@override $TopicPictureDtoCopyWith<$Res> get picture;

}
/// @nodoc
class __$TopicDtoCopyWithImpl<$Res>
    implements _$TopicDtoCopyWith<$Res> {
  __$TopicDtoCopyWithImpl(this._self, this._then);

  final _TopicDto _self;
  final $Res Function(_TopicDto) _then;

/// Create a copy of TopicDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? picture = null,}) {
  return _then(_TopicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,picture: null == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as TopicPictureDto,
  ));
}

/// Create a copy of TopicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TopicPictureDtoCopyWith<$Res> get picture {
  
  return $TopicPictureDtoCopyWith<$Res>(_self.picture, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// @nodoc
mixin _$TopicPictureDto {

 String get path; String get variant;
/// Create a copy of TopicPictureDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicPictureDtoCopyWith<TopicPictureDto> get copyWith => _$TopicPictureDtoCopyWithImpl<TopicPictureDto>(this as TopicPictureDto, _$identity);

  /// Serializes this TopicPictureDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TopicPictureDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicPictureDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TopicPictureDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as TopicPictureDto;
  return 'TopicPictureDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $TopicPictureDtoCopyWith<$Res>  {
  factory $TopicPictureDtoCopyWith(TopicPictureDto value, $Res Function(TopicPictureDto) _then) = _$TopicPictureDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$TopicPictureDtoCopyWithImpl<$Res>
    implements $TopicPictureDtoCopyWith<$Res> {
  _$TopicPictureDtoCopyWithImpl(this._self, this._then);

  final TopicPictureDto _self;
  final $Res Function(TopicPictureDto) _then;

/// Create a copy of TopicPictureDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(TopicPictureDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TopicPictureDto].
extension TopicPictureDtoPatterns on TopicPictureDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicPictureDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicPictureDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicPictureDto value)  $default,){
final _that = this;
switch (_that) {
case _TopicPictureDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicPictureDto value)?  $default,){
final _that = this;
switch (_that) {
case _TopicPictureDto() when $default != null:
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
case _TopicPictureDto() when $default != null:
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
case _TopicPictureDto():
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
case _TopicPictureDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopicPictureDto implements TopicPictureDto {
  const _TopicPictureDto({required this.path, required this.variant});
  factory _TopicPictureDto.fromJson(Map<String, dynamic> json) => _$TopicPictureDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of TopicPictureDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicPictureDtoCopyWith<_TopicPictureDto> get copyWith => __$TopicPictureDtoCopyWithImpl<_TopicPictureDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicPictureDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicPictureDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'TopicPictureDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$TopicPictureDtoCopyWith<$Res> implements $TopicPictureDtoCopyWith<$Res> {
  factory _$TopicPictureDtoCopyWith(_TopicPictureDto value, $Res Function(_TopicPictureDto) _then) = __$TopicPictureDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$TopicPictureDtoCopyWithImpl<$Res>
    implements _$TopicPictureDtoCopyWith<$Res> {
  __$TopicPictureDtoCopyWithImpl(this._self, this._then);

  final _TopicPictureDto _self;
  final $Res Function(_TopicPictureDto) _then;

/// Create a copy of TopicPictureDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_TopicPictureDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
