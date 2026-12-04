// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'term_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TermDto {

 int get id; String get term; TermPictureDto get picture; int get since; int get related;
/// Create a copy of TermDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TermDtoCopyWith<TermDto> get copyWith => _$TermDtoCopyWithImpl<TermDto>(this as TermDto, _$identity);

  /// Serializes this TermDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TermDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TermDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.term, _this.term) || other.term == _this.term)&&(identical(other.picture, _this.picture) || other.picture == _this.picture)&&(identical(other.since, _this.since) || other.since == _this.since)&&(identical(other.related, _this.related) || other.related == _this.related));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TermDto;
  return Object.hash(runtimeType,_this.id,_this.term,_this.picture,_this.since,_this.related);
}

@override
String toString() {
  final _this = this as TermDto;
  return 'TermDto(id: ${_this.id}, term: ${_this.term}, picture: ${_this.picture}, since: ${_this.since}, related: ${_this.related})';
}


}

/// @nodoc
abstract mixin class $TermDtoCopyWith<$Res>  {
  factory $TermDtoCopyWith(TermDto value, $Res Function(TermDto) _then) = _$TermDtoCopyWithImpl;
@useResult
$Res call({
 int id, String term, TermPictureDto picture, int since, int related
});


$TermPictureDtoCopyWith<$Res> get picture;

}
/// @nodoc
class _$TermDtoCopyWithImpl<$Res>
    implements $TermDtoCopyWith<$Res> {
  _$TermDtoCopyWithImpl(this._self, this._then);

  final TermDto _self;
  final $Res Function(TermDto) _then;

/// Create a copy of TermDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? term = null,Object? picture = null,Object? since = null,Object? related = null,}) {
  return _then(TermDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,picture: null == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as TermPictureDto,since: null == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as int,related: null == related ? _self.related : related // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of TermDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TermPictureDtoCopyWith<$Res> get picture {
  
  return $TermPictureDtoCopyWith<$Res>(_self.picture, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// Adds pattern-matching-related methods to [TermDto].
extension TermDtoPatterns on TermDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TermDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TermDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TermDto value)  $default,){
final _that = this;
switch (_that) {
case _TermDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TermDto value)?  $default,){
final _that = this;
switch (_that) {
case _TermDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String term,  TermPictureDto picture,  int since,  int related)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TermDto() when $default != null:
return $default(_that.id,_that.term,_that.picture,_that.since,_that.related);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String term,  TermPictureDto picture,  int since,  int related)  $default,) {final _that = this;
switch (_that) {
case _TermDto():
return $default(_that.id,_that.term,_that.picture,_that.since,_that.related);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String term,  TermPictureDto picture,  int since,  int related)?  $default,) {final _that = this;
switch (_that) {
case _TermDto() when $default != null:
return $default(_that.id,_that.term,_that.picture,_that.since,_that.related);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TermDto implements TermDto {
  const _TermDto({required this.id, required this.term, required this.picture, required this.since, required this.related});
  factory _TermDto.fromJson(Map<String, dynamic> json) => _$TermDtoFromJson(json);

@override final  int id;
@override final  String term;
@override final  TermPictureDto picture;
@override final  int since;
@override final  int related;

/// Create a copy of TermDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TermDtoCopyWith<_TermDto> get copyWith => __$TermDtoCopyWithImpl<_TermDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TermDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TermDto&&(identical(other.id, id) || other.id == id)&&(identical(other.term, term) || other.term == term)&&(identical(other.picture, picture) || other.picture == picture)&&(identical(other.since, since) || other.since == since)&&(identical(other.related, related) || other.related == related));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,term,picture,since,related);
}

@override
String toString() {
    return 'TermDto(id: $id, term: $term, picture: $picture, since: $since, related: $related)';
}


}

/// @nodoc
abstract mixin class _$TermDtoCopyWith<$Res> implements $TermDtoCopyWith<$Res> {
  factory _$TermDtoCopyWith(_TermDto value, $Res Function(_TermDto) _then) = __$TermDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String term, TermPictureDto picture, int since, int related
});


@override $TermPictureDtoCopyWith<$Res> get picture;

}
/// @nodoc
class __$TermDtoCopyWithImpl<$Res>
    implements _$TermDtoCopyWith<$Res> {
  __$TermDtoCopyWithImpl(this._self, this._then);

  final _TermDto _self;
  final $Res Function(_TermDto) _then;

/// Create a copy of TermDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? term = null,Object? picture = null,Object? since = null,Object? related = null,}) {
  return _then(_TermDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,picture: null == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as TermPictureDto,since: null == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as int,related: null == related ? _self.related : related // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of TermDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TermPictureDtoCopyWith<$Res> get picture {
  
  return $TermPictureDtoCopyWith<$Res>(_self.picture, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// @nodoc
mixin _$TermPictureDto {

 String get path; String get variant;
/// Create a copy of TermPictureDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TermPictureDtoCopyWith<TermPictureDto> get copyWith => _$TermPictureDtoCopyWithImpl<TermPictureDto>(this as TermPictureDto, _$identity);

  /// Serializes this TermPictureDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TermPictureDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TermPictureDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TermPictureDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as TermPictureDto;
  return 'TermPictureDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $TermPictureDtoCopyWith<$Res>  {
  factory $TermPictureDtoCopyWith(TermPictureDto value, $Res Function(TermPictureDto) _then) = _$TermPictureDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$TermPictureDtoCopyWithImpl<$Res>
    implements $TermPictureDtoCopyWith<$Res> {
  _$TermPictureDtoCopyWithImpl(this._self, this._then);

  final TermPictureDto _self;
  final $Res Function(TermPictureDto) _then;

/// Create a copy of TermPictureDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(TermPictureDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TermPictureDto].
extension TermPictureDtoPatterns on TermPictureDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TermPictureDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TermPictureDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TermPictureDto value)  $default,){
final _that = this;
switch (_that) {
case _TermPictureDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TermPictureDto value)?  $default,){
final _that = this;
switch (_that) {
case _TermPictureDto() when $default != null:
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
case _TermPictureDto() when $default != null:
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
case _TermPictureDto():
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
case _TermPictureDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TermPictureDto implements TermPictureDto {
  const _TermPictureDto({required this.path, required this.variant});
  factory _TermPictureDto.fromJson(Map<String, dynamic> json) => _$TermPictureDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of TermPictureDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TermPictureDtoCopyWith<_TermPictureDto> get copyWith => __$TermPictureDtoCopyWithImpl<_TermPictureDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TermPictureDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TermPictureDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'TermPictureDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$TermPictureDtoCopyWith<$Res> implements $TermPictureDtoCopyWith<$Res> {
  factory _$TermPictureDtoCopyWith(_TermPictureDto value, $Res Function(_TermPictureDto) _then) = __$TermPictureDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$TermPictureDtoCopyWithImpl<$Res>
    implements _$TermPictureDtoCopyWith<$Res> {
  __$TermPictureDtoCopyWithImpl(this._self, this._then);

  final _TermPictureDto _self;
  final $Res Function(_TermPictureDto) _then;

/// Create a copy of TermPictureDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_TermPictureDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
