// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RequestDto {

 int get id; String get name; RequestIconDto get icon; int get status; int get millis;
/// Create a copy of RequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestDtoCopyWith<RequestDto> get copyWith => _$RequestDtoCopyWithImpl<RequestDto>(this as RequestDto, _$identity);

  /// Serializes this RequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.millis, _this.millis) || other.millis == _this.millis));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RequestDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.icon,_this.status,_this.millis);
}

@override
String toString() {
  final _this = this as RequestDto;
  return 'RequestDto(id: ${_this.id}, name: ${_this.name}, icon: ${_this.icon}, status: ${_this.status}, millis: ${_this.millis})';
}


}

/// @nodoc
abstract mixin class $RequestDtoCopyWith<$Res>  {
  factory $RequestDtoCopyWith(RequestDto value, $Res Function(RequestDto) _then) = _$RequestDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, RequestIconDto icon, int status, int millis
});


$RequestIconDtoCopyWith<$Res> get icon;

}
/// @nodoc
class _$RequestDtoCopyWithImpl<$Res>
    implements $RequestDtoCopyWith<$Res> {
  _$RequestDtoCopyWithImpl(this._self, this._then);

  final RequestDto _self;
  final $Res Function(RequestDto) _then;

/// Create a copy of RequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? status = null,Object? millis = null,}) {
  return _then(RequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as RequestIconDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,millis: null == millis ? _self.millis : millis // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of RequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestIconDtoCopyWith<$Res> get icon {
  
  return $RequestIconDtoCopyWith<$Res>(_self.icon, (value) {
    return _then(_self.copyWith(icon: value));
  });
}
}


/// Adds pattern-matching-related methods to [RequestDto].
extension RequestDtoPatterns on RequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestDto value)  $default,){
final _that = this;
switch (_that) {
case _RequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _RequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  RequestIconDto icon,  int status,  int millis)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestDto() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.status,_that.millis);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  RequestIconDto icon,  int status,  int millis)  $default,) {final _that = this;
switch (_that) {
case _RequestDto():
return $default(_that.id,_that.name,_that.icon,_that.status,_that.millis);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  RequestIconDto icon,  int status,  int millis)?  $default,) {final _that = this;
switch (_that) {
case _RequestDto() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.status,_that.millis);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RequestDto implements RequestDto {
  const _RequestDto({required this.id, required this.name, required this.icon, required this.status, required this.millis});
  factory _RequestDto.fromJson(Map<String, dynamic> json) => _$RequestDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  RequestIconDto icon;
@override final  int status;
@override final  int millis;

/// Create a copy of RequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestDtoCopyWith<_RequestDto> get copyWith => __$RequestDtoCopyWithImpl<_RequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.status, status) || other.status == status)&&(identical(other.millis, millis) || other.millis == millis));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,icon,status,millis);
}

@override
String toString() {
    return 'RequestDto(id: $id, name: $name, icon: $icon, status: $status, millis: $millis)';
}


}

/// @nodoc
abstract mixin class _$RequestDtoCopyWith<$Res> implements $RequestDtoCopyWith<$Res> {
  factory _$RequestDtoCopyWith(_RequestDto value, $Res Function(_RequestDto) _then) = __$RequestDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, RequestIconDto icon, int status, int millis
});


@override $RequestIconDtoCopyWith<$Res> get icon;

}
/// @nodoc
class __$RequestDtoCopyWithImpl<$Res>
    implements _$RequestDtoCopyWith<$Res> {
  __$RequestDtoCopyWithImpl(this._self, this._then);

  final _RequestDto _self;
  final $Res Function(_RequestDto) _then;

/// Create a copy of RequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? status = null,Object? millis = null,}) {
  return _then(_RequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as RequestIconDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,millis: null == millis ? _self.millis : millis // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of RequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestIconDtoCopyWith<$Res> get icon {
  
  return $RequestIconDtoCopyWith<$Res>(_self.icon, (value) {
    return _then(_self.copyWith(icon: value));
  });
}
}


/// @nodoc
mixin _$RequestIconDto {

 String get path; String get variant;
/// Create a copy of RequestIconDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestIconDtoCopyWith<RequestIconDto> get copyWith => _$RequestIconDtoCopyWithImpl<RequestIconDto>(this as RequestIconDto, _$identity);

  /// Serializes this RequestIconDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RequestIconDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestIconDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RequestIconDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as RequestIconDto;
  return 'RequestIconDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $RequestIconDtoCopyWith<$Res>  {
  factory $RequestIconDtoCopyWith(RequestIconDto value, $Res Function(RequestIconDto) _then) = _$RequestIconDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$RequestIconDtoCopyWithImpl<$Res>
    implements $RequestIconDtoCopyWith<$Res> {
  _$RequestIconDtoCopyWithImpl(this._self, this._then);

  final RequestIconDto _self;
  final $Res Function(RequestIconDto) _then;

/// Create a copy of RequestIconDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(RequestIconDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RequestIconDto].
extension RequestIconDtoPatterns on RequestIconDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestIconDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestIconDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestIconDto value)  $default,){
final _that = this;
switch (_that) {
case _RequestIconDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestIconDto value)?  $default,){
final _that = this;
switch (_that) {
case _RequestIconDto() when $default != null:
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
case _RequestIconDto() when $default != null:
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
case _RequestIconDto():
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
case _RequestIconDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestIconDto implements RequestIconDto {
  const _RequestIconDto({required this.path, required this.variant});
  factory _RequestIconDto.fromJson(Map<String, dynamic> json) => _$RequestIconDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of RequestIconDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestIconDtoCopyWith<_RequestIconDto> get copyWith => __$RequestIconDtoCopyWithImpl<_RequestIconDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestIconDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestIconDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'RequestIconDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$RequestIconDtoCopyWith<$Res> implements $RequestIconDtoCopyWith<$Res> {
  factory _$RequestIconDtoCopyWith(_RequestIconDto value, $Res Function(_RequestIconDto) _then) = __$RequestIconDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$RequestIconDtoCopyWithImpl<$Res>
    implements _$RequestIconDtoCopyWith<$Res> {
  __$RequestIconDtoCopyWithImpl(this._self, this._then);

  final _RequestIconDto _self;
  final $Res Function(_RequestIconDto) _then;

/// Create a copy of RequestIconDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_RequestIconDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
