// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourite_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FavouriteDto {

 int get id; String get title; FavouriteCoverDto get cover; String get kind; int get addedDaysAgo;
/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteDtoCopyWith<FavouriteDto> get copyWith => _$FavouriteDtoCopyWithImpl<FavouriteDto>(this as FavouriteDto, _$identity);

  /// Serializes this FavouriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FavouriteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouriteDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.addedDaysAgo, _this.addedDaysAgo) || other.addedDaysAgo == _this.addedDaysAgo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FavouriteDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.kind,_this.addedDaysAgo);
}

@override
String toString() {
  final _this = this as FavouriteDto;
  return 'FavouriteDto(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, kind: ${_this.kind}, addedDaysAgo: ${_this.addedDaysAgo})';
}


}

/// @nodoc
abstract mixin class $FavouriteDtoCopyWith<$Res>  {
  factory $FavouriteDtoCopyWith(FavouriteDto value, $Res Function(FavouriteDto) _then) = _$FavouriteDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, FavouriteCoverDto cover, String kind, int addedDaysAgo
});


$FavouriteCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$FavouriteDtoCopyWithImpl<$Res>
    implements $FavouriteDtoCopyWith<$Res> {
  _$FavouriteDtoCopyWithImpl(this._self, this._then);

  final FavouriteDto _self;
  final $Res Function(FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? kind = null,Object? addedDaysAgo = null,}) {
  return _then(FavouriteDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as FavouriteCoverDto,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,addedDaysAgo: null == addedDaysAgo ? _self.addedDaysAgo : addedDaysAgo // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FavouriteCoverDtoCopyWith<$Res> get cover {
  
  return $FavouriteCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [FavouriteDto].
extension FavouriteDtoPatterns on FavouriteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouriteDto value)  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  FavouriteCoverDto cover,  String kind,  int addedDaysAgo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.kind,_that.addedDaysAgo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  FavouriteCoverDto cover,  String kind,  int addedDaysAgo)  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto():
return $default(_that.id,_that.title,_that.cover,_that.kind,_that.addedDaysAgo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  FavouriteCoverDto cover,  String kind,  int addedDaysAgo)?  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.kind,_that.addedDaysAgo);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FavouriteDto implements FavouriteDto {
  const _FavouriteDto({required this.id, required this.title, required this.cover, required this.kind, required this.addedDaysAgo});
  factory _FavouriteDto.fromJson(Map<String, dynamic> json) => _$FavouriteDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  FavouriteCoverDto cover;
@override final  String kind;
@override final  int addedDaysAgo;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteDtoCopyWith<_FavouriteDto> get copyWith => __$FavouriteDtoCopyWithImpl<_FavouriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavouriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouriteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.addedDaysAgo, addedDaysAgo) || other.addedDaysAgo == addedDaysAgo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,kind,addedDaysAgo);
}

@override
String toString() {
    return 'FavouriteDto(id: $id, title: $title, cover: $cover, kind: $kind, addedDaysAgo: $addedDaysAgo)';
}


}

/// @nodoc
abstract mixin class _$FavouriteDtoCopyWith<$Res> implements $FavouriteDtoCopyWith<$Res> {
  factory _$FavouriteDtoCopyWith(_FavouriteDto value, $Res Function(_FavouriteDto) _then) = __$FavouriteDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, FavouriteCoverDto cover, String kind, int addedDaysAgo
});


@override $FavouriteCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$FavouriteDtoCopyWithImpl<$Res>
    implements _$FavouriteDtoCopyWith<$Res> {
  __$FavouriteDtoCopyWithImpl(this._self, this._then);

  final _FavouriteDto _self;
  final $Res Function(_FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? kind = null,Object? addedDaysAgo = null,}) {
  return _then(_FavouriteDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as FavouriteCoverDto,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,addedDaysAgo: null == addedDaysAgo ? _self.addedDaysAgo : addedDaysAgo // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FavouriteCoverDtoCopyWith<$Res> get cover {
  
  return $FavouriteCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$FavouriteCoverDto {

 String get path; String get variant;
/// Create a copy of FavouriteCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteCoverDtoCopyWith<FavouriteCoverDto> get copyWith => _$FavouriteCoverDtoCopyWithImpl<FavouriteCoverDto>(this as FavouriteCoverDto, _$identity);

  /// Serializes this FavouriteCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FavouriteCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouriteCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FavouriteCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as FavouriteCoverDto;
  return 'FavouriteCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $FavouriteCoverDtoCopyWith<$Res>  {
  factory $FavouriteCoverDtoCopyWith(FavouriteCoverDto value, $Res Function(FavouriteCoverDto) _then) = _$FavouriteCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$FavouriteCoverDtoCopyWithImpl<$Res>
    implements $FavouriteCoverDtoCopyWith<$Res> {
  _$FavouriteCoverDtoCopyWithImpl(this._self, this._then);

  final FavouriteCoverDto _self;
  final $Res Function(FavouriteCoverDto) _then;

/// Create a copy of FavouriteCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(FavouriteCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouriteCoverDto].
extension FavouriteCoverDtoPatterns on FavouriteCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouriteCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouriteCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouriteCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _FavouriteCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouriteCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavouriteCoverDto() when $default != null:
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
case _FavouriteCoverDto() when $default != null:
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
case _FavouriteCoverDto():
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
case _FavouriteCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavouriteCoverDto implements FavouriteCoverDto {
  const _FavouriteCoverDto({required this.path, required this.variant});
  factory _FavouriteCoverDto.fromJson(Map<String, dynamic> json) => _$FavouriteCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of FavouriteCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteCoverDtoCopyWith<_FavouriteCoverDto> get copyWith => __$FavouriteCoverDtoCopyWithImpl<_FavouriteCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavouriteCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouriteCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'FavouriteCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$FavouriteCoverDtoCopyWith<$Res> implements $FavouriteCoverDtoCopyWith<$Res> {
  factory _$FavouriteCoverDtoCopyWith(_FavouriteCoverDto value, $Res Function(_FavouriteCoverDto) _then) = __$FavouriteCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$FavouriteCoverDtoCopyWithImpl<$Res>
    implements _$FavouriteCoverDtoCopyWith<$Res> {
  __$FavouriteCoverDtoCopyWithImpl(this._self, this._then);

  final _FavouriteCoverDto _self;
  final $Res Function(_FavouriteCoverDto) _then;

/// Create a copy of FavouriteCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_FavouriteCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
