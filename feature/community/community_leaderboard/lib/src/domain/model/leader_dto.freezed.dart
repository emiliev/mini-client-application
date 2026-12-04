// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leader_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderDto {

 int get id; String get handle; LeaderAvatarDto get avatar; int get points; int get streakDays; bool get moderator;
/// Create a copy of LeaderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderDtoCopyWith<LeaderDto> get copyWith => _$LeaderDtoCopyWithImpl<LeaderDto>(this as LeaderDto, _$identity);

  /// Serializes this LeaderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.handle, _this.handle) || other.handle == _this.handle)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.points, _this.points) || other.points == _this.points)&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&(identical(other.moderator, _this.moderator) || other.moderator == _this.moderator));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaderDto;
  return Object.hash(runtimeType,_this.id,_this.handle,_this.avatar,_this.points,_this.streakDays,_this.moderator);
}

@override
String toString() {
  final _this = this as LeaderDto;
  return 'LeaderDto(id: ${_this.id}, handle: ${_this.handle}, avatar: ${_this.avatar}, points: ${_this.points}, streakDays: ${_this.streakDays}, moderator: ${_this.moderator})';
}


}

/// @nodoc
abstract mixin class $LeaderDtoCopyWith<$Res>  {
  factory $LeaderDtoCopyWith(LeaderDto value, $Res Function(LeaderDto) _then) = _$LeaderDtoCopyWithImpl;
@useResult
$Res call({
 int id, String handle, LeaderAvatarDto avatar, int points, int streakDays, bool moderator
});


$LeaderAvatarDtoCopyWith<$Res> get avatar;

}
/// @nodoc
class _$LeaderDtoCopyWithImpl<$Res>
    implements $LeaderDtoCopyWith<$Res> {
  _$LeaderDtoCopyWithImpl(this._self, this._then);

  final LeaderDto _self;
  final $Res Function(LeaderDto) _then;

/// Create a copy of LeaderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? handle = null,Object? avatar = null,Object? points = null,Object? streakDays = null,Object? moderator = null,}) {
  return _then(LeaderDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as LeaderAvatarDto,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,moderator: null == moderator ? _self.moderator : moderator // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LeaderDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaderAvatarDtoCopyWith<$Res> get avatar {
  
  return $LeaderAvatarDtoCopyWith<$Res>(_self.avatar, (value) {
    return _then(_self.copyWith(avatar: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeaderDto].
extension LeaderDtoPatterns on LeaderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderDto value)  $default,){
final _that = this;
switch (_that) {
case _LeaderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderDto value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String handle,  LeaderAvatarDto avatar,  int points,  int streakDays,  bool moderator)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderDto() when $default != null:
return $default(_that.id,_that.handle,_that.avatar,_that.points,_that.streakDays,_that.moderator);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String handle,  LeaderAvatarDto avatar,  int points,  int streakDays,  bool moderator)  $default,) {final _that = this;
switch (_that) {
case _LeaderDto():
return $default(_that.id,_that.handle,_that.avatar,_that.points,_that.streakDays,_that.moderator);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String handle,  LeaderAvatarDto avatar,  int points,  int streakDays,  bool moderator)?  $default,) {final _that = this;
switch (_that) {
case _LeaderDto() when $default != null:
return $default(_that.id,_that.handle,_that.avatar,_that.points,_that.streakDays,_that.moderator);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _LeaderDto implements LeaderDto {
  const _LeaderDto({required this.id, required this.handle, required this.avatar, required this.points, required this.streakDays, required this.moderator});
  factory _LeaderDto.fromJson(Map<String, dynamic> json) => _$LeaderDtoFromJson(json);

@override final  int id;
@override final  String handle;
@override final  LeaderAvatarDto avatar;
@override final  int points;
@override final  int streakDays;
@override final  bool moderator;

/// Create a copy of LeaderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderDtoCopyWith<_LeaderDto> get copyWith => __$LeaderDtoCopyWithImpl<_LeaderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderDto&&(identical(other.id, id) || other.id == id)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.points, points) || other.points == points)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.moderator, moderator) || other.moderator == moderator));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,handle,avatar,points,streakDays,moderator);
}

@override
String toString() {
    return 'LeaderDto(id: $id, handle: $handle, avatar: $avatar, points: $points, streakDays: $streakDays, moderator: $moderator)';
}


}

/// @nodoc
abstract mixin class _$LeaderDtoCopyWith<$Res> implements $LeaderDtoCopyWith<$Res> {
  factory _$LeaderDtoCopyWith(_LeaderDto value, $Res Function(_LeaderDto) _then) = __$LeaderDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String handle, LeaderAvatarDto avatar, int points, int streakDays, bool moderator
});


@override $LeaderAvatarDtoCopyWith<$Res> get avatar;

}
/// @nodoc
class __$LeaderDtoCopyWithImpl<$Res>
    implements _$LeaderDtoCopyWith<$Res> {
  __$LeaderDtoCopyWithImpl(this._self, this._then);

  final _LeaderDto _self;
  final $Res Function(_LeaderDto) _then;

/// Create a copy of LeaderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? handle = null,Object? avatar = null,Object? points = null,Object? streakDays = null,Object? moderator = null,}) {
  return _then(_LeaderDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as LeaderAvatarDto,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,moderator: null == moderator ? _self.moderator : moderator // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LeaderDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaderAvatarDtoCopyWith<$Res> get avatar {
  
  return $LeaderAvatarDtoCopyWith<$Res>(_self.avatar, (value) {
    return _then(_self.copyWith(avatar: value));
  });
}
}


/// @nodoc
mixin _$LeaderAvatarDto {

 String get path; String get variant;
/// Create a copy of LeaderAvatarDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderAvatarDtoCopyWith<LeaderAvatarDto> get copyWith => _$LeaderAvatarDtoCopyWithImpl<LeaderAvatarDto>(this as LeaderAvatarDto, _$identity);

  /// Serializes this LeaderAvatarDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaderAvatarDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderAvatarDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaderAvatarDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as LeaderAvatarDto;
  return 'LeaderAvatarDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $LeaderAvatarDtoCopyWith<$Res>  {
  factory $LeaderAvatarDtoCopyWith(LeaderAvatarDto value, $Res Function(LeaderAvatarDto) _then) = _$LeaderAvatarDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$LeaderAvatarDtoCopyWithImpl<$Res>
    implements $LeaderAvatarDtoCopyWith<$Res> {
  _$LeaderAvatarDtoCopyWithImpl(this._self, this._then);

  final LeaderAvatarDto _self;
  final $Res Function(LeaderAvatarDto) _then;

/// Create a copy of LeaderAvatarDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(LeaderAvatarDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderAvatarDto].
extension LeaderAvatarDtoPatterns on LeaderAvatarDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderAvatarDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderAvatarDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderAvatarDto value)  $default,){
final _that = this;
switch (_that) {
case _LeaderAvatarDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderAvatarDto value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderAvatarDto() when $default != null:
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
case _LeaderAvatarDto() when $default != null:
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
case _LeaderAvatarDto():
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
case _LeaderAvatarDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderAvatarDto implements LeaderAvatarDto {
  const _LeaderAvatarDto({required this.path, required this.variant});
  factory _LeaderAvatarDto.fromJson(Map<String, dynamic> json) => _$LeaderAvatarDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of LeaderAvatarDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderAvatarDtoCopyWith<_LeaderAvatarDto> get copyWith => __$LeaderAvatarDtoCopyWithImpl<_LeaderAvatarDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderAvatarDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderAvatarDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'LeaderAvatarDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$LeaderAvatarDtoCopyWith<$Res> implements $LeaderAvatarDtoCopyWith<$Res> {
  factory _$LeaderAvatarDtoCopyWith(_LeaderAvatarDto value, $Res Function(_LeaderAvatarDto) _then) = __$LeaderAvatarDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$LeaderAvatarDtoCopyWithImpl<$Res>
    implements _$LeaderAvatarDtoCopyWith<$Res> {
  __$LeaderAvatarDtoCopyWithImpl(this._self, this._then);

  final _LeaderAvatarDto _self;
  final $Res Function(_LeaderAvatarDto) _then;

/// Create a copy of LeaderAvatarDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_LeaderAvatarDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
