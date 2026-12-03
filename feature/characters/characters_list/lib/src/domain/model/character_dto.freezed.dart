// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterDto {

 int get id; String get name; String get description; DateTime get modified; ThumbnailDto get thumbnail;
/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterDtoCopyWith<CharacterDto> get copyWith => _$CharacterDtoCopyWithImpl<CharacterDto>(this as CharacterDto, _$identity);

  /// Serializes this CharacterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CharacterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.modified, _this.modified) || other.modified == _this.modified)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CharacterDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.modified,_this.thumbnail);
}

@override
String toString() {
  final _this = this as CharacterDto;
  return 'CharacterDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, modified: ${_this.modified}, thumbnail: ${_this.thumbnail})';
}


}

/// @nodoc
abstract mixin class $CharacterDtoCopyWith<$Res>  {
  factory $CharacterDtoCopyWith(CharacterDto value, $Res Function(CharacterDto) _then) = _$CharacterDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description, DateTime modified, ThumbnailDto thumbnail
});


$ThumbnailDtoCopyWith<$Res> get thumbnail;

}
/// @nodoc
class _$CharacterDtoCopyWithImpl<$Res>
    implements $CharacterDtoCopyWith<$Res> {
  _$CharacterDtoCopyWithImpl(this._self, this._then);

  final CharacterDto _self;
  final $Res Function(CharacterDto) _then;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? modified = null,Object? thumbnail = null,}) {
  return _then(CharacterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as DateTime,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ThumbnailDto,
  ));
}
/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThumbnailDtoCopyWith<$Res> get thumbnail {
  
  return $ThumbnailDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharacterDto].
extension CharacterDtoPatterns on CharacterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterDto value)  $default,){
final _that = this;
switch (_that) {
case _CharacterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterDto value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description,  DateTime modified,  ThumbnailDto thumbnail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.modified,_that.thumbnail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description,  DateTime modified,  ThumbnailDto thumbnail)  $default,) {final _that = this;
switch (_that) {
case _CharacterDto():
return $default(_that.id,_that.name,_that.description,_that.modified,_that.thumbnail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description,  DateTime modified,  ThumbnailDto thumbnail)?  $default,) {final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.modified,_that.thumbnail);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CharacterDto implements CharacterDto {
  const _CharacterDto({required this.id, required this.name, required this.description, required this.modified, required this.thumbnail});
  factory _CharacterDto.fromJson(Map<String, dynamic> json) => _$CharacterDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String description;
@override final  DateTime modified;
@override final  ThumbnailDto thumbnail;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterDtoCopyWith<_CharacterDto> get copyWith => __$CharacterDtoCopyWithImpl<_CharacterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,modified,thumbnail);
}

@override
String toString() {
    return 'CharacterDto(id: $id, name: $name, description: $description, modified: $modified, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class _$CharacterDtoCopyWith<$Res> implements $CharacterDtoCopyWith<$Res> {
  factory _$CharacterDtoCopyWith(_CharacterDto value, $Res Function(_CharacterDto) _then) = __$CharacterDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description, DateTime modified, ThumbnailDto thumbnail
});


@override $ThumbnailDtoCopyWith<$Res> get thumbnail;

}
/// @nodoc
class __$CharacterDtoCopyWithImpl<$Res>
    implements _$CharacterDtoCopyWith<$Res> {
  __$CharacterDtoCopyWithImpl(this._self, this._then);

  final _CharacterDto _self;
  final $Res Function(_CharacterDto) _then;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? modified = null,Object? thumbnail = null,}) {
  return _then(_CharacterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as DateTime,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ThumbnailDto,
  ));
}

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThumbnailDtoCopyWith<$Res> get thumbnail {
  
  return $ThumbnailDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// @nodoc
mixin _$ThumbnailDto {

 String get path; String get variant;
/// Create a copy of ThumbnailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThumbnailDtoCopyWith<ThumbnailDto> get copyWith => _$ThumbnailDtoCopyWithImpl<ThumbnailDto>(this as ThumbnailDto, _$identity);

  /// Serializes this ThumbnailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ThumbnailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThumbnailDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ThumbnailDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ThumbnailDto;
  return 'ThumbnailDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ThumbnailDtoCopyWith<$Res>  {
  factory $ThumbnailDtoCopyWith(ThumbnailDto value, $Res Function(ThumbnailDto) _then) = _$ThumbnailDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ThumbnailDtoCopyWithImpl<$Res>
    implements $ThumbnailDtoCopyWith<$Res> {
  _$ThumbnailDtoCopyWithImpl(this._self, this._then);

  final ThumbnailDto _self;
  final $Res Function(ThumbnailDto) _then;

/// Create a copy of ThumbnailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ThumbnailDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ThumbnailDto].
extension ThumbnailDtoPatterns on ThumbnailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThumbnailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThumbnailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThumbnailDto value)  $default,){
final _that = this;
switch (_that) {
case _ThumbnailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThumbnailDto value)?  $default,){
final _that = this;
switch (_that) {
case _ThumbnailDto() when $default != null:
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
case _ThumbnailDto() when $default != null:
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
case _ThumbnailDto():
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
case _ThumbnailDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThumbnailDto implements ThumbnailDto {
  const _ThumbnailDto({required this.path, required this.variant});
  factory _ThumbnailDto.fromJson(Map<String, dynamic> json) => _$ThumbnailDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ThumbnailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThumbnailDtoCopyWith<_ThumbnailDto> get copyWith => __$ThumbnailDtoCopyWithImpl<_ThumbnailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ThumbnailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThumbnailDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ThumbnailDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ThumbnailDtoCopyWith<$Res> implements $ThumbnailDtoCopyWith<$Res> {
  factory _$ThumbnailDtoCopyWith(_ThumbnailDto value, $Res Function(_ThumbnailDto) _then) = __$ThumbnailDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ThumbnailDtoCopyWithImpl<$Res>
    implements _$ThumbnailDtoCopyWith<$Res> {
  __$ThumbnailDtoCopyWithImpl(this._self, this._then);

  final _ThumbnailDto _self;
  final $Res Function(_ThumbnailDto) _then;

/// Create a copy of ThumbnailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ThumbnailDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RelatedComicDto {

 int get id; String get title; int get issueNumber; int get seriesId;/// A `YYYY-MM-DD` day, kept as text so it round-trips.
 String get releaseDate; ThumbnailDto get cover;
/// Create a copy of RelatedComicDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RelatedComicDtoCopyWith<RelatedComicDto> get copyWith => _$RelatedComicDtoCopyWithImpl<RelatedComicDto>(this as RelatedComicDto, _$identity);

  /// Serializes this RelatedComicDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RelatedComicDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RelatedComicDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.issueNumber, _this.issueNumber) || other.issueNumber == _this.issueNumber)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RelatedComicDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.issueNumber,_this.seriesId,_this.releaseDate,_this.cover);
}

@override
String toString() {
  final _this = this as RelatedComicDto;
  return 'RelatedComicDto(id: ${_this.id}, title: ${_this.title}, issueNumber: ${_this.issueNumber}, seriesId: ${_this.seriesId}, releaseDate: ${_this.releaseDate}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $RelatedComicDtoCopyWith<$Res>  {
  factory $RelatedComicDtoCopyWith(RelatedComicDto value, $Res Function(RelatedComicDto) _then) = _$RelatedComicDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ThumbnailDto cover
});


$ThumbnailDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$RelatedComicDtoCopyWithImpl<$Res>
    implements $RelatedComicDtoCopyWith<$Res> {
  _$RelatedComicDtoCopyWithImpl(this._self, this._then);

  final RelatedComicDto _self;
  final $Res Function(RelatedComicDto) _then;

/// Create a copy of RelatedComicDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,}) {
  return _then(RelatedComicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ThumbnailDto,
  ));
}
/// Create a copy of RelatedComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThumbnailDtoCopyWith<$Res> get cover {
  
  return $ThumbnailDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [RelatedComicDto].
extension RelatedComicDtoPatterns on RelatedComicDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RelatedComicDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RelatedComicDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RelatedComicDto value)  $default,){
final _that = this;
switch (_that) {
case _RelatedComicDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RelatedComicDto value)?  $default,){
final _that = this;
switch (_that) {
case _RelatedComicDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ThumbnailDto cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RelatedComicDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ThumbnailDto cover)  $default,) {final _that = this;
switch (_that) {
case _RelatedComicDto():
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ThumbnailDto cover)?  $default,) {final _that = this;
switch (_that) {
case _RelatedComicDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RelatedComicDto implements RelatedComicDto {
  const _RelatedComicDto({required this.id, required this.title, required this.issueNumber, required this.seriesId, required this.releaseDate, required this.cover});
  factory _RelatedComicDto.fromJson(Map<String, dynamic> json) => _$RelatedComicDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  int issueNumber;
@override final  int seriesId;
/// A `YYYY-MM-DD` day, kept as text so it round-trips.
@override final  String releaseDate;
@override final  ThumbnailDto cover;

/// Create a copy of RelatedComicDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RelatedComicDtoCopyWith<_RelatedComicDto> get copyWith => __$RelatedComicDtoCopyWithImpl<_RelatedComicDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RelatedComicDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RelatedComicDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.issueNumber, issueNumber) || other.issueNumber == issueNumber)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.cover, cover) || other.cover == cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,issueNumber,seriesId,releaseDate,cover);
}

@override
String toString() {
    return 'RelatedComicDto(id: $id, title: $title, issueNumber: $issueNumber, seriesId: $seriesId, releaseDate: $releaseDate, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$RelatedComicDtoCopyWith<$Res> implements $RelatedComicDtoCopyWith<$Res> {
  factory _$RelatedComicDtoCopyWith(_RelatedComicDto value, $Res Function(_RelatedComicDto) _then) = __$RelatedComicDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ThumbnailDto cover
});


@override $ThumbnailDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$RelatedComicDtoCopyWithImpl<$Res>
    implements _$RelatedComicDtoCopyWith<$Res> {
  __$RelatedComicDtoCopyWithImpl(this._self, this._then);

  final _RelatedComicDto _self;
  final $Res Function(_RelatedComicDto) _then;

/// Create a copy of RelatedComicDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,}) {
  return _then(_RelatedComicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ThumbnailDto,
  ));
}

/// Create a copy of RelatedComicDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ThumbnailDtoCopyWith<$Res> get cover {
  
  return $ThumbnailDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}

// dart format on
