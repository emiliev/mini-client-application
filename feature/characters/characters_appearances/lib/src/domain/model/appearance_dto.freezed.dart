// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appearance_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppearanceDto {

 int get id; String get title; AppearanceCoverDto get cover; String get role; int get year; int get pages;
/// Create a copy of AppearanceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppearanceDtoCopyWith<AppearanceDto> get copyWith => _$AppearanceDtoCopyWithImpl<AppearanceDto>(this as AppearanceDto, _$identity);

  /// Serializes this AppearanceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppearanceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppearanceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.pages, _this.pages) || other.pages == _this.pages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppearanceDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.role,_this.year,_this.pages);
}

@override
String toString() {
  final _this = this as AppearanceDto;
  return 'AppearanceDto(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, role: ${_this.role}, year: ${_this.year}, pages: ${_this.pages})';
}


}

/// @nodoc
abstract mixin class $AppearanceDtoCopyWith<$Res>  {
  factory $AppearanceDtoCopyWith(AppearanceDto value, $Res Function(AppearanceDto) _then) = _$AppearanceDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, AppearanceCoverDto cover, String role, int year, int pages
});


$AppearanceCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$AppearanceDtoCopyWithImpl<$Res>
    implements $AppearanceDtoCopyWith<$Res> {
  _$AppearanceDtoCopyWithImpl(this._self, this._then);

  final AppearanceDto _self;
  final $Res Function(AppearanceDto) _then;

/// Create a copy of AppearanceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? role = null,Object? year = null,Object? pages = null,}) {
  return _then(AppearanceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as AppearanceCoverDto,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AppearanceDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppearanceCoverDtoCopyWith<$Res> get cover {
  
  return $AppearanceCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppearanceDto].
extension AppearanceDtoPatterns on AppearanceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppearanceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppearanceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppearanceDto value)  $default,){
final _that = this;
switch (_that) {
case _AppearanceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppearanceDto value)?  $default,){
final _that = this;
switch (_that) {
case _AppearanceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  AppearanceCoverDto cover,  String role,  int year,  int pages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppearanceDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.role,_that.year,_that.pages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  AppearanceCoverDto cover,  String role,  int year,  int pages)  $default,) {final _that = this;
switch (_that) {
case _AppearanceDto():
return $default(_that.id,_that.title,_that.cover,_that.role,_that.year,_that.pages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  AppearanceCoverDto cover,  String role,  int year,  int pages)?  $default,) {final _that = this;
switch (_that) {
case _AppearanceDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.role,_that.year,_that.pages);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _AppearanceDto implements AppearanceDto {
  const _AppearanceDto({required this.id, required this.title, required this.cover, required this.role, required this.year, required this.pages});
  factory _AppearanceDto.fromJson(Map<String, dynamic> json) => _$AppearanceDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  AppearanceCoverDto cover;
@override final  String role;
@override final  int year;
@override final  int pages;

/// Create a copy of AppearanceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppearanceDtoCopyWith<_AppearanceDto> get copyWith => __$AppearanceDtoCopyWithImpl<_AppearanceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppearanceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppearanceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.role, role) || other.role == role)&&(identical(other.year, year) || other.year == year)&&(identical(other.pages, pages) || other.pages == pages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,role,year,pages);
}

@override
String toString() {
    return 'AppearanceDto(id: $id, title: $title, cover: $cover, role: $role, year: $year, pages: $pages)';
}


}

/// @nodoc
abstract mixin class _$AppearanceDtoCopyWith<$Res> implements $AppearanceDtoCopyWith<$Res> {
  factory _$AppearanceDtoCopyWith(_AppearanceDto value, $Res Function(_AppearanceDto) _then) = __$AppearanceDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, AppearanceCoverDto cover, String role, int year, int pages
});


@override $AppearanceCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$AppearanceDtoCopyWithImpl<$Res>
    implements _$AppearanceDtoCopyWith<$Res> {
  __$AppearanceDtoCopyWithImpl(this._self, this._then);

  final _AppearanceDto _self;
  final $Res Function(_AppearanceDto) _then;

/// Create a copy of AppearanceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? role = null,Object? year = null,Object? pages = null,}) {
  return _then(_AppearanceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as AppearanceCoverDto,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AppearanceDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppearanceCoverDtoCopyWith<$Res> get cover {
  
  return $AppearanceCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$AppearanceCoverDto {

 String get path; String get variant;
/// Create a copy of AppearanceCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppearanceCoverDtoCopyWith<AppearanceCoverDto> get copyWith => _$AppearanceCoverDtoCopyWithImpl<AppearanceCoverDto>(this as AppearanceCoverDto, _$identity);

  /// Serializes this AppearanceCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppearanceCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppearanceCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppearanceCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as AppearanceCoverDto;
  return 'AppearanceCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $AppearanceCoverDtoCopyWith<$Res>  {
  factory $AppearanceCoverDtoCopyWith(AppearanceCoverDto value, $Res Function(AppearanceCoverDto) _then) = _$AppearanceCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$AppearanceCoverDtoCopyWithImpl<$Res>
    implements $AppearanceCoverDtoCopyWith<$Res> {
  _$AppearanceCoverDtoCopyWithImpl(this._self, this._then);

  final AppearanceCoverDto _self;
  final $Res Function(AppearanceCoverDto) _then;

/// Create a copy of AppearanceCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(AppearanceCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppearanceCoverDto].
extension AppearanceCoverDtoPatterns on AppearanceCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppearanceCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppearanceCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppearanceCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _AppearanceCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppearanceCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _AppearanceCoverDto() when $default != null:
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
case _AppearanceCoverDto() when $default != null:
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
case _AppearanceCoverDto():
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
case _AppearanceCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppearanceCoverDto implements AppearanceCoverDto {
  const _AppearanceCoverDto({required this.path, required this.variant});
  factory _AppearanceCoverDto.fromJson(Map<String, dynamic> json) => _$AppearanceCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of AppearanceCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppearanceCoverDtoCopyWith<_AppearanceCoverDto> get copyWith => __$AppearanceCoverDtoCopyWithImpl<_AppearanceCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppearanceCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppearanceCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'AppearanceCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$AppearanceCoverDtoCopyWith<$Res> implements $AppearanceCoverDtoCopyWith<$Res> {
  factory _$AppearanceCoverDtoCopyWith(_AppearanceCoverDto value, $Res Function(_AppearanceCoverDto) _then) = __$AppearanceCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$AppearanceCoverDtoCopyWithImpl<$Res>
    implements _$AppearanceCoverDtoCopyWith<$Res> {
  __$AppearanceCoverDtoCopyWithImpl(this._self, this._then);

  final _AppearanceCoverDto _self;
  final $Res Function(_AppearanceCoverDto) _then;

/// Create a copy of AppearanceCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_AppearanceCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
