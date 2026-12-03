// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VisitDto {

 int get id; String get title; VisitPictureDto get picture; int get minutesAgo; bool get finished;
/// Create a copy of VisitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitDtoCopyWith<VisitDto> get copyWith => _$VisitDtoCopyWithImpl<VisitDto>(this as VisitDto, _$identity);

  /// Serializes this VisitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VisitDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.picture, _this.picture) || other.picture == _this.picture)&&(identical(other.minutesAgo, _this.minutesAgo) || other.minutesAgo == _this.minutesAgo)&&(identical(other.finished, _this.finished) || other.finished == _this.finished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VisitDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.picture,_this.minutesAgo,_this.finished);
}

@override
String toString() {
  final _this = this as VisitDto;
  return 'VisitDto(id: ${_this.id}, title: ${_this.title}, picture: ${_this.picture}, minutesAgo: ${_this.minutesAgo}, finished: ${_this.finished})';
}


}

/// @nodoc
abstract mixin class $VisitDtoCopyWith<$Res>  {
  factory $VisitDtoCopyWith(VisitDto value, $Res Function(VisitDto) _then) = _$VisitDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, VisitPictureDto picture, int minutesAgo, bool finished
});


$VisitPictureDtoCopyWith<$Res> get picture;

}
/// @nodoc
class _$VisitDtoCopyWithImpl<$Res>
    implements $VisitDtoCopyWith<$Res> {
  _$VisitDtoCopyWithImpl(this._self, this._then);

  final VisitDto _self;
  final $Res Function(VisitDto) _then;

/// Create a copy of VisitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? picture = null,Object? minutesAgo = null,Object? finished = null,}) {
  return _then(VisitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,picture: null == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as VisitPictureDto,minutesAgo: null == minutesAgo ? _self.minutesAgo : minutesAgo // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of VisitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitPictureDtoCopyWith<$Res> get picture {
  
  return $VisitPictureDtoCopyWith<$Res>(_self.picture, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// Adds pattern-matching-related methods to [VisitDto].
extension VisitDtoPatterns on VisitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitDto value)  $default,){
final _that = this;
switch (_that) {
case _VisitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitDto value)?  $default,){
final _that = this;
switch (_that) {
case _VisitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  VisitPictureDto picture,  int minutesAgo,  bool finished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitDto() when $default != null:
return $default(_that.id,_that.title,_that.picture,_that.minutesAgo,_that.finished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  VisitPictureDto picture,  int minutesAgo,  bool finished)  $default,) {final _that = this;
switch (_that) {
case _VisitDto():
return $default(_that.id,_that.title,_that.picture,_that.minutesAgo,_that.finished);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  VisitPictureDto picture,  int minutesAgo,  bool finished)?  $default,) {final _that = this;
switch (_that) {
case _VisitDto() when $default != null:
return $default(_that.id,_that.title,_that.picture,_that.minutesAgo,_that.finished);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _VisitDto implements VisitDto {
  const _VisitDto({required this.id, required this.title, required this.picture, required this.minutesAgo, required this.finished});
  factory _VisitDto.fromJson(Map<String, dynamic> json) => _$VisitDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  VisitPictureDto picture;
@override final  int minutesAgo;
@override final  bool finished;

/// Create a copy of VisitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitDtoCopyWith<_VisitDto> get copyWith => __$VisitDtoCopyWithImpl<_VisitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.picture, picture) || other.picture == picture)&&(identical(other.minutesAgo, minutesAgo) || other.minutesAgo == minutesAgo)&&(identical(other.finished, finished) || other.finished == finished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,picture,minutesAgo,finished);
}

@override
String toString() {
    return 'VisitDto(id: $id, title: $title, picture: $picture, minutesAgo: $minutesAgo, finished: $finished)';
}


}

/// @nodoc
abstract mixin class _$VisitDtoCopyWith<$Res> implements $VisitDtoCopyWith<$Res> {
  factory _$VisitDtoCopyWith(_VisitDto value, $Res Function(_VisitDto) _then) = __$VisitDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, VisitPictureDto picture, int minutesAgo, bool finished
});


@override $VisitPictureDtoCopyWith<$Res> get picture;

}
/// @nodoc
class __$VisitDtoCopyWithImpl<$Res>
    implements _$VisitDtoCopyWith<$Res> {
  __$VisitDtoCopyWithImpl(this._self, this._then);

  final _VisitDto _self;
  final $Res Function(_VisitDto) _then;

/// Create a copy of VisitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? picture = null,Object? minutesAgo = null,Object? finished = null,}) {
  return _then(_VisitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,picture: null == picture ? _self.picture : picture // ignore: cast_nullable_to_non_nullable
as VisitPictureDto,minutesAgo: null == minutesAgo ? _self.minutesAgo : minutesAgo // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VisitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitPictureDtoCopyWith<$Res> get picture {
  
  return $VisitPictureDtoCopyWith<$Res>(_self.picture, (value) {
    return _then(_self.copyWith(picture: value));
  });
}
}


/// @nodoc
mixin _$VisitPictureDto {

 String get path; String get variant;
/// Create a copy of VisitPictureDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitPictureDtoCopyWith<VisitPictureDto> get copyWith => _$VisitPictureDtoCopyWithImpl<VisitPictureDto>(this as VisitPictureDto, _$identity);

  /// Serializes this VisitPictureDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VisitPictureDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitPictureDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VisitPictureDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as VisitPictureDto;
  return 'VisitPictureDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $VisitPictureDtoCopyWith<$Res>  {
  factory $VisitPictureDtoCopyWith(VisitPictureDto value, $Res Function(VisitPictureDto) _then) = _$VisitPictureDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$VisitPictureDtoCopyWithImpl<$Res>
    implements $VisitPictureDtoCopyWith<$Res> {
  _$VisitPictureDtoCopyWithImpl(this._self, this._then);

  final VisitPictureDto _self;
  final $Res Function(VisitPictureDto) _then;

/// Create a copy of VisitPictureDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(VisitPictureDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitPictureDto].
extension VisitPictureDtoPatterns on VisitPictureDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitPictureDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitPictureDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitPictureDto value)  $default,){
final _that = this;
switch (_that) {
case _VisitPictureDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitPictureDto value)?  $default,){
final _that = this;
switch (_that) {
case _VisitPictureDto() when $default != null:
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
case _VisitPictureDto() when $default != null:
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
case _VisitPictureDto():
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
case _VisitPictureDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VisitPictureDto implements VisitPictureDto {
  const _VisitPictureDto({required this.path, required this.variant});
  factory _VisitPictureDto.fromJson(Map<String, dynamic> json) => _$VisitPictureDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of VisitPictureDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitPictureDtoCopyWith<_VisitPictureDto> get copyWith => __$VisitPictureDtoCopyWithImpl<_VisitPictureDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitPictureDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitPictureDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'VisitPictureDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$VisitPictureDtoCopyWith<$Res> implements $VisitPictureDtoCopyWith<$Res> {
  factory _$VisitPictureDtoCopyWith(_VisitPictureDto value, $Res Function(_VisitPictureDto) _then) = __$VisitPictureDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$VisitPictureDtoCopyWithImpl<$Res>
    implements _$VisitPictureDtoCopyWith<$Res> {
  __$VisitPictureDtoCopyWithImpl(this._self, this._then);

  final _VisitPictureDto _self;
  final $Res Function(_VisitPictureDto) _then;

/// Create a copy of VisitPictureDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_VisitPictureDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
