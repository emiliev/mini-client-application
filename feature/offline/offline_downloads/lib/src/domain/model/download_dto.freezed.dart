// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadDto {

 int get id; String get title; DownloadCoverDto get cover; int get sizeMb; int get expiresInDays;
/// Create a copy of DownloadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadDtoCopyWith<DownloadDto> get copyWith => _$DownloadDtoCopyWithImpl<DownloadDto>(this as DownloadDto, _$identity);

  /// Serializes this DownloadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.sizeMb, _this.sizeMb) || other.sizeMb == _this.sizeMb)&&(identical(other.expiresInDays, _this.expiresInDays) || other.expiresInDays == _this.expiresInDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.sizeMb,_this.expiresInDays);
}

@override
String toString() {
  final _this = this as DownloadDto;
  return 'DownloadDto(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, sizeMb: ${_this.sizeMb}, expiresInDays: ${_this.expiresInDays})';
}


}

/// @nodoc
abstract mixin class $DownloadDtoCopyWith<$Res>  {
  factory $DownloadDtoCopyWith(DownloadDto value, $Res Function(DownloadDto) _then) = _$DownloadDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, DownloadCoverDto cover, int sizeMb, int expiresInDays
});


$DownloadCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$DownloadDtoCopyWithImpl<$Res>
    implements $DownloadDtoCopyWith<$Res> {
  _$DownloadDtoCopyWithImpl(this._self, this._then);

  final DownloadDto _self;
  final $Res Function(DownloadDto) _then;

/// Create a copy of DownloadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? sizeMb = null,Object? expiresInDays = null,}) {
  return _then(DownloadDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as DownloadCoverDto,sizeMb: null == sizeMb ? _self.sizeMb : sizeMb // ignore: cast_nullable_to_non_nullable
as int,expiresInDays: null == expiresInDays ? _self.expiresInDays : expiresInDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of DownloadDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadCoverDtoCopyWith<$Res> get cover {
  
  return $DownloadCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloadDto].
extension DownloadDtoPatterns on DownloadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadDto value)  $default,){
final _that = this;
switch (_that) {
case _DownloadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadDto value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  DownloadCoverDto cover,  int sizeMb,  int expiresInDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.sizeMb,_that.expiresInDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  DownloadCoverDto cover,  int sizeMb,  int expiresInDays)  $default,) {final _that = this;
switch (_that) {
case _DownloadDto():
return $default(_that.id,_that.title,_that.cover,_that.sizeMb,_that.expiresInDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  DownloadCoverDto cover,  int sizeMb,  int expiresInDays)?  $default,) {final _that = this;
switch (_that) {
case _DownloadDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.sizeMb,_that.expiresInDays);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _DownloadDto implements DownloadDto {
  const _DownloadDto({required this.id, required this.title, required this.cover, required this.sizeMb, required this.expiresInDays});
  factory _DownloadDto.fromJson(Map<String, dynamic> json) => _$DownloadDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  DownloadCoverDto cover;
@override final  int sizeMb;
@override final  int expiresInDays;

/// Create a copy of DownloadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadDtoCopyWith<_DownloadDto> get copyWith => __$DownloadDtoCopyWithImpl<_DownloadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.sizeMb, sizeMb) || other.sizeMb == sizeMb)&&(identical(other.expiresInDays, expiresInDays) || other.expiresInDays == expiresInDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,sizeMb,expiresInDays);
}

@override
String toString() {
    return 'DownloadDto(id: $id, title: $title, cover: $cover, sizeMb: $sizeMb, expiresInDays: $expiresInDays)';
}


}

/// @nodoc
abstract mixin class _$DownloadDtoCopyWith<$Res> implements $DownloadDtoCopyWith<$Res> {
  factory _$DownloadDtoCopyWith(_DownloadDto value, $Res Function(_DownloadDto) _then) = __$DownloadDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, DownloadCoverDto cover, int sizeMb, int expiresInDays
});


@override $DownloadCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$DownloadDtoCopyWithImpl<$Res>
    implements _$DownloadDtoCopyWith<$Res> {
  __$DownloadDtoCopyWithImpl(this._self, this._then);

  final _DownloadDto _self;
  final $Res Function(_DownloadDto) _then;

/// Create a copy of DownloadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? sizeMb = null,Object? expiresInDays = null,}) {
  return _then(_DownloadDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as DownloadCoverDto,sizeMb: null == sizeMb ? _self.sizeMb : sizeMb // ignore: cast_nullable_to_non_nullable
as int,expiresInDays: null == expiresInDays ? _self.expiresInDays : expiresInDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of DownloadDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadCoverDtoCopyWith<$Res> get cover {
  
  return $DownloadCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$DownloadCoverDto {

 String get path; String get variant;
/// Create a copy of DownloadCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadCoverDtoCopyWith<DownloadCoverDto> get copyWith => _$DownloadCoverDtoCopyWithImpl<DownloadCoverDto>(this as DownloadCoverDto, _$identity);

  /// Serializes this DownloadCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as DownloadCoverDto;
  return 'DownloadCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $DownloadCoverDtoCopyWith<$Res>  {
  factory $DownloadCoverDtoCopyWith(DownloadCoverDto value, $Res Function(DownloadCoverDto) _then) = _$DownloadCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$DownloadCoverDtoCopyWithImpl<$Res>
    implements $DownloadCoverDtoCopyWith<$Res> {
  _$DownloadCoverDtoCopyWithImpl(this._self, this._then);

  final DownloadCoverDto _self;
  final $Res Function(DownloadCoverDto) _then;

/// Create a copy of DownloadCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(DownloadCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadCoverDto].
extension DownloadCoverDtoPatterns on DownloadCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _DownloadCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadCoverDto() when $default != null:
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
case _DownloadCoverDto() when $default != null:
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
case _DownloadCoverDto():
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
case _DownloadCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadCoverDto implements DownloadCoverDto {
  const _DownloadCoverDto({required this.path, required this.variant});
  factory _DownloadCoverDto.fromJson(Map<String, dynamic> json) => _$DownloadCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of DownloadCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadCoverDtoCopyWith<_DownloadCoverDto> get copyWith => __$DownloadCoverDtoCopyWithImpl<_DownloadCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'DownloadCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$DownloadCoverDtoCopyWith<$Res> implements $DownloadCoverDtoCopyWith<$Res> {
  factory _$DownloadCoverDtoCopyWith(_DownloadCoverDto value, $Res Function(_DownloadCoverDto) _then) = __$DownloadCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$DownloadCoverDtoCopyWithImpl<$Res>
    implements _$DownloadCoverDtoCopyWith<$Res> {
  __$DownloadCoverDtoCopyWithImpl(this._self, this._then);

  final _DownloadCoverDto _self;
  final $Res Function(_DownloadCoverDto) _then;

/// Create a copy of DownloadCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_DownloadCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
